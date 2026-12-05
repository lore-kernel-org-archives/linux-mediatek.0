Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20305606A686
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 08:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BipkJc3M;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=S5YuN0pT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bEi19mVsFnwOyGGuHtF3FxQueGl36jfirvLs8kWVllU=; b=BipkJc3M9zAeEdid9dEWsOP95J
	o5ZvbI8W7PNCl/4mZ3ygWwXGpyuDcV5j8pAtKf6yb+GV4WKTTZBn/XIhlZV196LUPtGz6dgAHPv7A
	q/E3Lrff+6O3h8x6v6IH0X4ac5cNq5OaMyr3huCxZexoY4BIf4s+ywQ8nu1oC66HYt/XUZCT0cP67
	E6bJbYjeT/opBLf0F2+WhtD3QthkoII12AnqQUi/2SDxw9BcNxhuyHyTI37Br5EiUL5l3zl7cNkcX
	X+RK0R+aQr258PoOs8FS3E9kvdkKZ6rngr0idXZthYERo+NZ+qs6o+OWJOXbrOhfWevoCu6yYID0e
	sc2mHCXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlDv-00000002A7H-3RIz;
	Sat, 05 Dec 2026 08:34:27 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlDc-000000029sm-0gzM;
	Sat, 05 Dec 2026 08:34:12 +0000
X-UUID: a05496b4f08611f1a36277631523a8d6-20261205
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=bEi19mVsFnwOyGGuHtF3FxQueGl36jfirvLs8kWVllU=;
	b=S5YuN0pT+wtyLvIZbKlcJazHdp/zUnrKYjGU9OGditwGzlzui8BBWcLlewMz+ff57dW7XlZuCae9EhkErRMMroTyksM9W9AGJqZqMyjaPsOWK9reJwGXk9yb1+RrlxXCNe/tXNRHhNgcJtwP6GeGherVFSLPidvXmg42ZOFKRzY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d53e8063-d533-45cd-a58b-ef4a93e3eae4,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:53993767-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a05496b4f08611f1a36277631523a8d6-20261205
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1600492522; Sat, 05 Dec 2026 01:34:03 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 5 Dec 2026 16:34:00 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sat, 5 Dec 2026 16:33:59 +0800
From: Chunfeng Yun <chunfeng.yun@mediatek.com>
To: Mika Westerberg <westeri@kernel.org>
CC: Andreas Noever <andreas.noever@gmail.com>, Konrad Dybcio
	<konrad.dybcio@oss.qualcomm.com>, Sven Peter <sven@kernel.org>, Yehezkel
 Bernat <YehezkelShB@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, <linux-kernel@vger.kernel.org>,
	<linux-usb@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mediatek@lists.infradead.org>, Chunfeng Yun
	<chunfeng.yun@mediatek.com>
Subject: [PATCH v4 04/14] thunderbolt: Encapsulate router device type checks in switch.c
Date: Sat, 5 Dec 2026 16:33:29 +0800
Message-ID: <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_003408_269379_862D9617 
X-CRM114-Status: GOOD (  17.71  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, tb_is_switch() and tb_to_switch() are inline functions in
tb.h that directly inspect dev->type == &tb_switch_type. In addition,
pci.c has an open-coded child router lookup in
icl_nhi_is_device_connected() that calls tb_is_switch().

This directly exposes the internal struct device_type tb_switch_type to
outside files. In preparation for modularizing PCIe NHI and ICM support
into a separate module, this would require exporting the internal
tb_switch_type structure to avoid modpost undefined symbol errors.

Encapsulate router type inspection entirely within switch.c:
- Move tb_to_switch() out-of-line into switch.c.
- Move the child router check from pci.c to switch.c as
  tb_switch_has_children().

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
new patch
---
 drivers/thunderbolt/pci.c    | 17 +----------------
 drivers/thunderbolt/switch.c | 33 +++++++++++++++++++++++++++++++++
 drivers/thunderbolt/tb.h     |  9 ++-------
 3 files changed, 36 insertions(+), 23 deletions(-)

diff --git a/drivers/thunderbolt/pci.c b/drivers/thunderbolt/pci.c
index 11543bcb5634..c1f9ed93c364 100644
--- a/drivers/thunderbolt/pci.c
+++ b/drivers/thunderbolt/pci.c
@@ -324,21 +324,6 @@ static const struct tb_nhi_ops pci_nhi_default_ops = {
 
 #define ICL_LC_MAILBOX_TIMEOUT	500 /* ms */
 
-static int check_for_device(struct device *dev, void *data)
-{
-	return tb_is_switch(dev);
-}
-
-static bool icl_nhi_is_device_connected(struct tb_nhi *nhi)
-{
-	struct tb *tb = dev_get_drvdata(nhi->dev);
-	int ret;
-
-	ret = device_for_each_child(&tb->root_switch->dev, NULL,
-				    check_for_device);
-	return ret > 0;
-}
-
 static int icl_nhi_force_power(struct tb_nhi *nhi, bool power)
 {
 	struct pci_dev *pdev = to_pci_dev(nhi->dev);
@@ -435,7 +420,7 @@ static int icl_nhi_suspend(struct tb_nhi *nhi)
 	struct tb *tb = dev_get_drvdata(nhi->dev);
 	int ret;
 
-	if (icl_nhi_is_device_connected(nhi))
+	if (tb_switch_has_children(tb->root_switch))
 		return 0;
 
 	if (tb_switch_is_icm(tb->root_switch)) {
diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
index d22d8db8f890..0388c20c574a 100644
--- a/drivers/thunderbolt/switch.c
+++ b/drivers/thunderbolt/switch.c
@@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type = {
 	.pm = &tb_switch_pm_ops,
 };
 
+/**
+ * tb_to_switch() - Return a router pointer from a device
+ * @dev: Device to check
+ *
+ * Return: Pointer to &struct tb_switch if @dev is a router, %NULL otherwise.
+ */
+struct tb_switch *tb_to_switch(const struct device *dev)
+{
+	if (tb_is_switch(dev))
+		return container_of(dev, struct tb_switch, dev);
+
+	return NULL;
+}
+
 static int tb_switch_get_generation(struct tb_switch *sw)
 {
 	if (tb_switch_is_usb4(sw))
@@ -3904,6 +3918,25 @@ struct tb_port *tb_switch_find_port(struct tb_switch *sw,
 	return NULL;
 }
 
+static int check_for_device(struct device *dev, void *data)
+{
+	return tb_is_switch(dev);
+}
+
+/**
+ * tb_switch_has_children() - Check if router has any child routers connected
+ * @sw: Router to check
+ *
+ * Return: %true if there is at least one child router connected to @sw.
+ */
+bool tb_switch_has_children(struct tb_switch *sw)
+{
+	int ret;
+
+	ret = device_for_each_child(&sw->dev, NULL, check_for_device);
+	return ret > 0;
+}
+
 /*
  * Can be used for read/write a specified PCIe bridge for any Thunderbolt 3
  * device. For now used only for Titan Ridge.
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index e86845762e22..9158b8f3580f 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -862,10 +862,12 @@ int tb_switch_wait_for_bit(struct tb_switch *sw, u32 offset, u32 bit,
 void tb_sw_set_unplugged(struct tb_switch *sw);
 struct tb_port *tb_switch_find_port(struct tb_switch *sw,
 				    enum tb_port_type type);
+bool tb_switch_has_children(struct tb_switch *sw);
 struct tb_switch *tb_switch_find_by_link_depth(struct tb *tb, u8 link,
 					       u8 depth);
 struct tb_switch *tb_switch_find_by_uuid(struct tb *tb, const uuid_t *uuid);
 struct tb_switch *tb_switch_find_by_route(struct tb *tb, u64 route);
+struct tb_switch *tb_to_switch(const struct device *dev);
 
 /**
  * tb_switch_for_each_port() - Iterate over each switch port
@@ -895,13 +897,6 @@ static inline bool tb_is_switch(const struct device *dev)
 	return dev->type == &tb_switch_type;
 }
 
-static inline struct tb_switch *tb_to_switch(const struct device *dev)
-{
-	if (tb_is_switch(dev))
-		return container_of(dev, struct tb_switch, dev);
-	return NULL;
-}
-
 static inline struct tb_switch *tb_switch_parent(struct tb_switch *sw)
 {
 	return tb_to_switch(sw->dev.parent);
-- 
2.45.2


