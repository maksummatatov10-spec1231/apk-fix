import com.android.tools.smali.dexlib2.AccessFlags;
import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.Opcode;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.dexlib2.iface.DexFile;
import com.android.tools.smali.dexlib2.iface.Field;
import com.android.tools.smali.dexlib2.iface.Method;
import com.android.tools.smali.dexlib2.iface.MethodImplementation;
import com.android.tools.smali.dexlib2.iface.instruction.Instruction;
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction;
import com.android.tools.smali.dexlib2.immutable.ImmutableClassDef;
import com.android.tools.smali.dexlib2.immutable.ImmutableField;
import com.android.tools.smali.dexlib2.immutable.ImmutableMethod;
import com.android.tools.smali.dexlib2.builder.MutableMethodImplementation;
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction11n;
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction21c;
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction22c;
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction35c;
import com.android.tools.smali.dexlib2.immutable.reference.ImmutableFieldReference;
import com.android.tools.smali.dexlib2.immutable.reference.ImmutableMethodReference;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
import com.android.tools.smali.dexlib2.writer.pool.DexPool;

import java.io.File;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/** Surgical dex patcher: modifies only targeted methods, no full smali round-trip. */
public class DexFastPatch {
    static MethodImplementation patchMain(Method m) {
        MethodImplementation impl = m.getImplementation();
        MutableMethodImplementation mi = new MutableMethodImplementation(impl);
        // Insert right after `move-object/from16 v1, p0` (index 0)
        if (mi.getInstructionCount() < 1) throw new RuntimeException("empty onCreate");
        String first = mi.getInstruction(0).getOpcode().name();
        if (!first.startsWith("MOVE_OBJECT")) throw new RuntimeException("unexpected onCreate[0]: " + first);
        ImmutableMethodReference ref = new ImmutableMethodReference(
                "Lcom/zyb/modmenu/ModMenu;", "start", "Landroid/app/Activity;", "V");
        mi.addInstruction(1, new BuilderInstruction35c(Opcode.INVOKE_STATIC, 1, 1, 0, 0, 0, ref));
        return mi;
    }

    static MethodImplementation patchHolder(Method m) {
        MethodImplementation impl = m.getImplementation();
        MutableMethodImplementation mi = new MutableMethodImplementation(impl);
        int p0 = impl.getRegisterCount() - 3;
        ImmutableFieldReference boolTrue = new ImmutableFieldReference(
                "Ljava/lang/Boolean;", "TRUE", "Ljava/lang/Boolean;");
        String[] fields = {"N", "Q"};
        int inserted = 0;
        for (int i = 0; i < mi.getInstructionCount(); i++) {
            Instruction insn = mi.getInstruction(i);
            String target = null;
            if (insn.getOpcode() == Opcode.IPUT_OBJECT && insn instanceof ReferenceInstruction) {
                String ref = ((ReferenceInstruction) insn).getReference().toString();
                for (String f : fields) {
                    if (ref.equals("Li96/g;->" + f + ":Li96/f;")) {
                        target = f;
                        break;
                    }
                }
            }
            if (target == null) continue;
            List<com.android.tools.smali.dexlib2.builder.BuilderInstruction> ins = new ArrayList<>();
            ins.add(new BuilderInstruction22c(Opcode.IGET_OBJECT, 2, p0,
                    new ImmutableFieldReference("Li96/g;", target, "Li96/f;")));
            ins.add(new BuilderInstruction21c(Opcode.SGET_OBJECT, 3, boolTrue));
            ins.add(new BuilderInstruction22c(Opcode.IPUT_OBJECT, 3, 2,
                    new ImmutableFieldReference("Li96/f;", "C", "Ljava/lang/Object;")));
            ins.add(new BuilderInstruction22c(Opcode.IPUT_OBJECT, 3, 2,
                    new ImmutableFieldReference("Li96/f;", "J", "Ljava/lang/Object;")));
            ins.add(new BuilderInstruction11n(Opcode.CONST_4, 4, 1));
            ins.add(new BuilderInstruction22c(Opcode.IPUT_BOOLEAN, 4, 2,
                    new ImmutableFieldReference("Li96/f;", "K", "Z")));
            int pos = i + 1 + inserted;
            for (int k = 0; k < ins.size(); k++) {
                mi.addInstruction(pos + k, ins.get(k));
            }
            inserted += ins.size();
        }
        if (inserted == 0) throw new RuntimeException("holder fields N/Q not found");
        System.out.println("holder patched: " + (inserted / 6) + " flags");
        return mi;
    }

    static ClassDef rewriteClass(ClassDef c, String mode) {
        String type = c.getType();
        if (mode.equals("main") && type.equals("Lcom/anthropic/claude/mainactivity/MainActivity;")) {
            for (Method m : c.getMethods()) {
                if (m.getName().equals("onCreate") && m.getReturnType().equals("V")) {
                    Method nm = new ImmutableMethod(m.getDefiningClass(), m.getName(), m.getParameters(),
                            m.getReturnType(), m.getAccessFlags(), m.getAnnotations(),
                            patchMain(m), m.getParameterAnnotations());
                    List<Method> ms = new ArrayList<>();
                    for (Method x : c.getMethods()) ms.add(x.equals(m) ? nm : x);
                    return new ImmutableClassDef(type, c.getAccessFlags(), c.getSuperclass(),
                            c.getInterfaces(), c.getSourceFile(), c.getAnnotations(), c.getFields(), ms);
                }
            }
            throw new RuntimeException("MainActivity.onCreate not found");
        }
        if (mode.equals("holder") && type.equals("Li96/g;")) {
            for (Method m : c.getMethods()) {
                if (m.getName().equals("<init>") && m.getParameters().size() == 3) {
                    Method nm = new ImmutableMethod(m.getDefiningClass(), m.getName(), m.getParameters(),
                            m.getReturnType(), m.getAccessFlags(), m.getAnnotations(),
                            patchHolder(m), m.getParameterAnnotations());
                    List<Method> ms = new ArrayList<>();
                    for (Method x : c.getMethods()) ms.add(x.equals(m) ? nm : x);
                    return new ImmutableClassDef(type, c.getAccessFlags(), c.getSuperclass(),
                            c.getInterfaces(), c.getSourceFile(), c.getAnnotations(), c.getFields(), ms);
                }
            }
            throw new RuntimeException("i96/g.<init> not found");
        }
        if (mode.equals("holder") && type.equals("Li96/f;")) {
            List<Field> fs = new ArrayList<>();
            boolean changed = false;
            for (Field f : c.getFields()) {
                if (f.getName().equals("C") && (f.getAccessFlags() & AccessFlags.FINAL) != 0) {
                    fs.add(new ImmutableField(f.getDefiningClass(), f.getName(), f.getType(),
                            f.getAccessFlags() & ~AccessFlags.FINAL, f.getInitialValue(), f.getAnnotations()));
                    changed = true;
                } else {
                    fs.add(f);
                }
            }
            if (!changed) throw new RuntimeException("i96/f.C final flag not found");
            return new ImmutableClassDef(type, c.getAccessFlags(), c.getSuperclass(),
                    c.getInterfaces(), c.getSourceFile(), c.getAnnotations(), fs, c.getMethods());
        }
        return c;
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 3) throw new IllegalArgumentException("usage: in.dex out.dex main|holder");
        DexFile dex = DexFileFactory.loadDexFile(new File(args[0]), 31);
        Set<ClassDef> out = new LinkedHashSet<>();
        int rewritten = 0;
        for (ClassDef c : dex.getClasses()) {
            ClassDef nc = rewriteClass(c, args[2]);
            out.add(nc);
            if (nc != c) rewritten++;
        }
        if (rewritten == 0) throw new RuntimeException("no classes rewritten for " + args[2]);
        DexPool pool = new DexPool(dex.getOpcodes());
        for (ClassDef c : out) pool.internClass(c);
        pool.writeTo(new FileDataStore(new File(args[1])));
        System.out.println("patched " + args[0] + " -> " + args[1] + " (" + rewritten + " classes)");
    }
}
