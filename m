Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A43606A329
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 07:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LaPtr8a4;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iL8csRy6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=67PSLz7dn7rmu7VVCk07/DxK8ZEf1EoKu9u1fEUiQVM=; b=LaPtr8a40FNn8jpxOJsrItOjcP
	YHuGcszznePZK+hOUZsWv/K3MqZPYQtApMDI0wFv3zNj6s9TmABNvIgwvDUVZR0F9ROrsqdS6MCza
	fY7zFmZ0MwjXxZScphBnsOtJmLMtqtAWuh0mEPouokPi3gmBWr+TnwgE95hE3cxFhhe8WMOjZq7ci
	OCtXaiWTRAihJooEdFQfWqErXiTIC+HGB4LmmTK5Ob/fGtuV6Z5rbEQ/KolrSGlrzRRhkI2a5tfXx
	zbmUs8M43+eNATdfon8CA7TyMq4j3Ay/+ZP9CzoO5lG/KSc2/kXQGISftdxccsUGz4ri+/cHq4Dgk
	2I6ppe6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHjO-00000002eTp-0ckI;
	Sat, 12 Dec 2026 07:41:22 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHjJ-00000002eSu-1lxd;
	Sat, 12 Dec 2026 07:41:19 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac4c2c0;
	Sat, 12 Dec 2026 15:41:14 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: sre@kernel.org
Cc: chiaen_wu@richtek.com,
	andy.shevchenko@gmail.com,
	stable@vger.kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] power: supply: mt6370-charger: Init attach_lock before registering psy
Date: Sat, 12 Dec 2026 15:41:12 +0800
Message-ID: <20261212074113.3138834-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26932e9d803a1kunm2f79015210be21
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk4eVh1CGEkaTUpOGh1OGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=iL8csRy6iIcBfI6KOvyMVFOd1EStWPBYFAUo5nb5Lv4uDJ2lD0X51Ic+e/8uVmnVG7Kbsd+CWClPNkI1m4mauxHS82rkc+a9JynGlxCSQd1fnmsK1VjFie1HoPaqvZZuTVlvEybBnsCna+1sbWcTHqY0iT3X0Xm6YjOqMSZXIHw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=67PSLz7dn7rmu7VVCk07/DxK8ZEf1EoKu9u1fEUiQVM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_234117_884469_E03BEEF5 
X-CRM114-Status: GOOD (  15.97  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt6370_chg_probe() calls mt6370_chg_init_psy(), which registers the
power supply device, before devm_mutex_init() initializes
priv->attach_lock. Once devm_power_supply_register() returns, the psy
device is visible in /sys/class/power_supply/ and psy->use_cnt > 0, so
a read of the "online" attribute reaches mt6370_chg_get_online(), which
executes mutex_lock(&priv->attach_lock) on a mutex that is still all
zeroes from the devm_kzalloc_obj() allocation. With CONFIG_DEBUG_MUTEXES
this triggers DEBUG_LOCKS_WARN_ON(lock->magic != lock) in
__mutex_lock(). On a kernel without the debug options the read is
silently unlocked, and a write to "online" (root-writable) in the same
window calls queue_work(priv->wq, ...) while priv->wq is still NULL.

The warning below is from a Linux 7.4.0-rc6 QEMU guest with
CONFIG_DEBUG_MUTEXES=y, CONFIG_PROVE_LOCKING=y and KASAN, with the
driver built unchanged as a module and the device created by a stub
platform device; a helper module held the window open for 1 s by
pausing the return of devm_power_supply_register() while an
unprivileged read of the "online" attribute landed inside it:

 DEBUG_LOCKS_WARN_ON(lock->magic != lock)
 WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa5d/0x1510, CPU#1: cat/87
 Call Trace:
  <TASK>
  mt6370_chg_get_property+0xbc/0x500 [mt6370_charger]
  ? __power_supply_get_property.part.0+0x87/0x260
  power_supply_get_property+0x78/0xc0
  power_supply_format_property+0x165/0x570
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  </TASK>

Move the psy registration after the attach_lock, workqueue and delayed
work initialization so that the lock and the workqueue are ready before
the device becomes visible. Registering the psy last would also make
devres unregister it first on the failure and unbind paths, while
devm_work_autocancel() cancels bc12_work later, and bc12_work calls
power_supply_changed(priv->psy). Add a devm action after the psy
registration that cancels bc12_work, so the work is quiesced before the
psy is unregistered. The moved block only depends on priv, and on the
failure exits between the old and the new position the psy has not been
registered yet, so no other error path changes.

Fixes: 233cb8a47d65 ("power: supply: mt6370: Add MediaTek MT6370 charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/power/supply/mt6370-charger.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

Tested on a Linux 7.4-rc6 kernel with CONFIG_DEBUG_MUTEXES=y,
CONFIG_PROVE_LOCKING=y and KASAN, with the driver built unchanged as a
module and the device created by a stub platform device. Reading the
"online" attribute inside the window after devm_power_supply_register()
returned produced the warning shown above in 4/4 runs without this
patch; with this patch applied, the same run produced no warning 1/1.
These runs used a kprobe_widen helper module to hold the window open
for 1 s; the natural window is the few instructions between
devm_power_supply_register() returning and devm_mutex_init(), and the
unwidened case was not demonstrated. On torvalds/master this patch was
only applied with git am and checked with checkpatch.pl --strict.

diff --git a/drivers/power/supply/mt6370-charger.c b/drivers/power/supply/mt6370-charger.c
index ceb246b8bf34..603f3f2c66a4 100644
--- a/drivers/power/supply/mt6370-charger.c
+++ b/drivers/power/supply/mt6370-charger.c
@@ -748,6 +748,13 @@ static int mt6370_chg_init_otg_regulator(struct mt6370_priv *priv)
 	return PTR_ERR_OR_ZERO(priv->rdev);
 }
 
+static void mt6370_chg_quiesce_bc12_work(void *data)
+{
+	struct mt6370_priv *priv = data;
+
+	cancel_work_sync(&priv->bc12_work);
+}
+
 static int mt6370_chg_init_psy(struct mt6370_priv *priv)
 {
 	struct power_supply_config cfg = {
@@ -874,10 +881,6 @@ static int mt6370_chg_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init OTG regulator\n");
 
-	ret = mt6370_chg_init_psy(priv);
-	if (ret)
-		return dev_err_probe(dev, ret, "Failed to init psy\n");
-
 	ret = devm_mutex_init(dev, &priv->attach_lock);
 	if (ret)
 		return ret;
@@ -896,6 +899,14 @@ static int mt6370_chg_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init mivr delayed work\n");
 
+	ret = mt6370_chg_init_psy(priv);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to init psy\n");
+
+	ret = devm_add_action_or_reset(dev, mt6370_chg_quiesce_bc12_work, priv);
+	if (ret)
+		return ret;
+
 	ret = mt6370_chg_init_setting(priv);
 	if (ret)
 		return dev_err_probe(dev, ret,
-- 
2.43.0


