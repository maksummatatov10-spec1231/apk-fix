package org.hndteam.deltarune;
public class NullBilling extends org.hndteam.deltarune.IRunnerBilling {
    public static final String EmptyString = "";

    public NullBilling(android.content.Context p1)
    {
        return;
    }

    public void Destroy()
    {
        return;
    }

    public void consumeCatalogItem(String p1, String p2)
    {
        android.util.Log.i("yoyo", "NULL-BILLING: Store is not available");
        return;
    }

    public void getCatalogItemDetails(String p2)
    {
        android.util.Log.i("yoyo", "NULL-BILLING: Store is not available");
        return;
    }

    protected String getContentPurchasedKey(String p1)
    {
        return "";
    }

    public void loadStore(String[] p2)
    {
        android.util.Log.i("yoyo", "NULL-BILLING: Store is not available");
        return;
    }

    public void purchaseCatalogItem(String p1, String p2, int p3)
    {
        android.util.Log.i("yoyo", "NULL-BILLING: Store is not available");
        return;
    }

    public void restorePurchasedItems()
    {
        android.util.Log.i("yoyo", "NULL-BILLING: Store is not available");
        return;
    }

    public void revokeCatalogItem(String p2)
    {
        android.util.Log.i("yoyo", "NULL-BILLING: Store is not available");
        return;
    }
}
