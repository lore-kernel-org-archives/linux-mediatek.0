Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CA260A2610
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 08:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ba/z2XMV;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=YujtxrJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FnG+JQAz/GNo6VMsAhqZB2xtCe5hmgXPsula1ftDGxs=; b=Ba/z2XMV2QxL05eFwZKCQhT36N
	j8nwZgly23ipWouhim9t0MnSkSz/YgBjoaWiIRbW8o8ODiR8zix3lxJm1shHgJVD/T7FHKmG9+RhL
	qq6j4e+/S4hFwhtYfUu1uj9d7eJNuGWvamGu/4qUpWaSuNvC5bzZud9zafcf7MAr7Vwc+453kvrnZ
	IJJnoTL5MTgGVLS5YOwlEofxwLsmus6/SowvXzw274rv1rITjZAHGtgPm+pEAZQjnevyYV5Ji0WAV
	Ocl/1XN4qoQrpbBxtonhMoyOXsVW0lANy4miFx3NyOPY2ORjS6EM3ufSd2UBlslh4ZWU6HbpcBxtL
	YQh+FmAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlDv-00000002A7S-3nEw;
	Sat, 05 Dec 2026 08:34:27 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlDd-000000029tx-3ueH;
	Sat, 05 Dec 2026 08:34:13 +0000
X-UUID: a27a3f34f08611f1a36277631523a8d6-20261205
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=FnG+JQAz/GNo6VMsAhqZB2xtCe5hmgXPsula1ftDGxs=;
	b=YujtxrJRDrnb7wUii25CvPTKZjn/47yoUp4Z+wUhHlGgonw+UH8AFrwUCyx68P3inKT6w4+pqJVezmdc9+e7Nnz8eQdch0IOAThELF/0988+xU8FPr7FdCwFKO7kYOCp6mcfbwt12DJaUK2E+glvn3M63HRtHc2uCdPWzBcWBa4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1c430449-5286-4ad2-b7b4-67cdba465f89,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9d63c631-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a27a3f34f08611f1a36277631523a8d6-20261205
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 600520943; Sat, 05 Dec 2026 01:34:06 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 5 Dec 2026 16:34:01 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sat, 5 Dec 2026 16:34:00 +0800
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
Subject: [PATCH v4 05/14] thunderbolt: Move rpm_complete bus walk to domain.c
Date: Sat, 5 Dec 2026 16:33:30 +0800
Message-ID: <20261205083342.4009278-6-chunfeng.yun@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_003410_023196_8AE1D714 
X-CRM114-Status: GOOD (  14.27  )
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

Currently, remove_unplugged_switch() in icm.c traverses all devices on
the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
before calling tb_switch_remove().

This creates a direct dependency on the internal struct bus_type
tb_bus_type in icm.c. When icm.c is modularized, this would require
exporting tb_bus_type to other modules, leaking subsystem core internals.

Encapsulate this bus traversal inside domain.c as tb_domain_complete_rpm().
This keeps tb_bus_type private to domain.c and eliminates the need to
export the bus structure.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
new patch
---
 drivers/thunderbolt/domain.c | 24 ++++++++++++++++++++++++
 drivers/thunderbolt/icm.c    | 17 +----------------
 drivers/thunderbolt/tb.h     |  1 +
 3 files changed, 26 insertions(+), 16 deletions(-)

diff --git a/drivers/thunderbolt/domain.c b/drivers/thunderbolt/domain.c
index 24611f05b3cd..075e0f8af1e8 100644
--- a/drivers/thunderbolt/domain.c
+++ b/drivers/thunderbolt/domain.c
@@ -881,6 +881,30 @@ int tb_domain_unregister_unplugged_xdomains(struct tb *tb)
 	return ctx.n;
 }
 
+static int complete_rpm(struct device *dev, void *data)
+{
+	struct tb_switch *sw = tb_to_switch(dev);
+
+	if (sw && sw->tb == data)
+		complete(&sw->rpm_complete);
+
+	return 0;
+}
+
+/**
+ * tb_domain_complete_rpm() - Signal runtime resume completion for router and below
+ * @tb: Domain the router belongs to
+ * @sw: Router to complete runtime resume
+ *
+ * Signal @sw and routers below for rpm_complete because
+ * tb_switch_remove() calls pm_runtime_get_sync() that then waits for it.
+ */
+void tb_domain_complete_rpm(struct tb *tb, struct tb_switch *sw)
+{
+	complete_rpm(&sw->dev, tb);
+	bus_for_each_dev(&tb_bus_type, &sw->dev, tb, complete_rpm);
+}
+
 int tb_domain_init(void)
 {
 	int ret;
diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
index a295a5e6cc9c..f2c387d226f0 100644
--- a/drivers/thunderbolt/icm.c
+++ b/drivers/thunderbolt/icm.c
@@ -2068,28 +2068,13 @@ static void icm_unplug_children(struct tb_switch *sw)
 	}
 }
 
-static int complete_rpm(struct device *dev, void *data)
-{
-	struct tb_switch *sw = tb_to_switch(dev);
-
-	if (sw && sw->tb == data)
-		complete(&sw->rpm_complete);
-	return 0;
-}
-
 static void remove_unplugged_switch(struct tb_switch *sw)
 {
 	struct device *parent = get_device(sw->dev.parent);
 
 	pm_runtime_get_sync(parent);
 
-	/*
-	 * Signal this and switches below for rpm_complete because
-	 * tb_switch_remove() calls pm_runtime_get_sync() that then waits
-	 * for it.
-	 */
-	complete_rpm(&sw->dev, sw->tb);
-	bus_for_each_dev(&tb_bus_type, &sw->dev, sw->tb, complete_rpm);
+	tb_domain_complete_rpm(sw->tb, sw);
 	tb_switch_remove(sw);
 
 	pm_runtime_mark_last_busy(parent);
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 9158b8f3580f..d6c188922ca1 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -797,6 +797,7 @@ int tb_domain_disconnect_xdomain_paths(struct tb *tb, struct tb_xdomain *xd,
 				       int receive_path, int receive_ring);
 int tb_domain_disconnect_all_paths(struct tb *tb);
 int tb_domain_unregister_unplugged_xdomains(struct tb *tb);
+void tb_domain_complete_rpm(struct tb *tb, struct tb_switch *sw);
 
 static inline struct tb *tb_domain_get(struct tb *tb)
 {
-- 
2.45.2


