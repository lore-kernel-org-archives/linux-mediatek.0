Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AD7606A6B8
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 08:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SVucMVpv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSDDrQ7o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SUgc8TCk8d9KxxWOGO1UMYkCljV1dJU2DUtTxfiAqAE=; b=SVucMVpvsAeJSPL7jzYNkwsZ8Q
	Py6jBr/ucQoWtHIWp2p9FdyUnIC1Ieoh98LzemNY1f8eEXr5JOg1iMtezrUNUjJihSsewx8/5Xna1
	QAXZbTmSZnaHZFuN6h9x7Cw0R9xLC+mF7NsfEtqDdzF+jzGJvX2uKnK0NCAYfq73HCxrYTwNBM4tt
	qxSsSVVat4pVVO6n66yFFPhjpbxVcdafR2bWsYmujoO8v3+mt77Sfo1UE0IOOKV5DuTol/OcJV/qA
	ue5Na490dX4bPY36VDVwHOFOvgnwTIdD/6hg+SmcI1VGwFcsfk+OFT45yZIScCbZsnTwZntqNrSmj
	jvGB9kRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI4l-0000000Cq67-0fyx;
	Wed, 23 Dec 2026 08:51:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI4j-0000000Cq4e-3CC4;
	Wed, 23 Dec 2026 08:51:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 826CE4482A;
	Wed, 23 Dec 2026 08:51:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798015917;
	b=ZXNQ2okTtUskiALK0SVP5r1m3hLuR+1p71DeltuoujyocJWw5B2nIUF/9U9+34aojHhr
	 PZeJAKxqciA+rqOOTZLY19GFS1HVOjL1vBTM4X9LmtGHf3f0ke8bckFOtxj5hAY/MGyuE
	 vFJQiaFiJmKRg1h/YDUeff3U2H1T9u4/wMeR60PX9hb1NjbV6eLBZB0K722EpNhWSzfEg
	 0j3qK+tW/6oaVljBKwIlNJe/fS7JmPOP9Ec1fPW3E90helRuoVA+ATd9i9FcjeVQAyra1
	 erZtjPRsFZWAa5M3qPDiBmAUo4ui78yeTGfCEwr+n9X9X4F3WM/tAPXfm9YuR1Ej3eQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015917;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SUgc8TCk8d9KxxWOGO1UMYkCljV1dJU2DUtTxfiAqAE=;
	b=SwlJgOztxdU9OMHAtvFf4zHw3kDILLlshHHMZCXyCRfyY/45idB2cJRyArOV24WlmRjU
	 husvb1dnD50/772d8l5kDY00GZdV5qUoRLbcVICqqkafFbiVISNljArBddMu1QpJ/zrba
	 gHRXlSnrVwY0ksEIyfI31PzkvWEDZyBL6Kdav9yDZAK8mtsX5PbubYMGtuDEMfWBERb7C
	 6EN2a6GPLTmKnUB8a+h0iaTEms9221XBGDDPj4DN3sMuEjr8E2ETWdfrcwWHLolJNvS8i
	 DPQBXTYLap9HfaDYmdkmiCtYgn5lLcjR6CkKmSeVNhG5DE/kJcvddSw4vwz6ZJD7f9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C09A61F000DA;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015917;
	bh=SUgc8TCk8d9KxxWOGO1UMYkCljV1dJU2DUtTxfiAqAE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iSDDrQ7otJkPLQn8kAqW0q3rv5XR7gxMHjxtiBuPlcLvVp6wAgWHM5ZkJ+9YwnSFm
	 e7eZY82C8RfBRiiZ3BhYU2rPZgw8kkc+al3DywsJS+25rdhLcuVReUrJXAcV2ije2l
	 q3hoMlQm7zv5ePxXfSTPZ38iobl+3O+bdaOnzgcZJHdWVQXBaJ/EYASKsLLEcy9CBW
	 PR4eMxH2GHRUzhcRPmEYRgFKlSzDQ2zFfaY3jMAniT5bkYHIfr3qTZj/gv/ZcmtIeE
	 Y1YHBGAUwaEPG2Zp/1wqlBJMCnWhQM8BWl7/aj8TKQfK+uTrx1infXdThMHdFHXvNs
	 0zBfI4HptTvQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4972656EB2;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 08:51:52 +0000
Subject: [PATCH net 3/3] net: ethernet: mtk_eth_soc: release PPE tables and
 debugfs on removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-ppe-fixes-v1-3-a77496249fd8@gmail.com>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
In-Reply-To: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>
Cc: netdev@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798015914; l=3437;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=Lx8NER4TW20DOWem9790buzZTjDJ8q6FCUI2w5wtjNE=;
 b=anFq4Rqdtms8irl9RgOLkJC5L53L4whTxx85T7e1PB5arDwXeKZYIxrhahm6wcF4EsaeJO8nA
 GKxgUWOROF6Ci8g390DMQ4tX32eHNrjEnAS7zn1rs4ILi0dd0CGglYm
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

Normal removal skips the PPE cleanup used by probe failure. The
debugfs directories survive both paths and can prevent a new PPE
instance from registering its files on rebind.

Keep the directory dentry in the PPE, remove the directory before
destroying the L2 table and invoke the same cleanup after netdev
and NAPI teardown on removal.

OpenAI Codex (GPT-6) assisted with the change and testing.

Fixes: ba37b7caf1ed ("net: ethernet: mtk_eth_soc: add support for initializing the PPE")
Fixes: 33fc42de3327 ("net: ethernet: mtk_eth_soc: support creating mac address based offload entries")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c     | 1 +
 drivers/net/ethernet/mediatek/mtk_ppe.c         | 2 ++
 drivers/net/ethernet/mediatek/mtk_ppe.h         | 2 +-
 drivers/net/ethernet/mediatek/mtk_ppe_debugfs.c | 6 ++++--
 4 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 191791221789..2a53c63fad8e 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -5476,6 +5476,7 @@ static void mtk_remove(struct platform_device *pdev)
 	mtk_free_dev(eth);
 	mtk_sgmii_destroy(eth);
 	free_netdev(eth->dummy_dev);
+	mtk_ppe_deinit(eth);
 	mtk_mdio_cleanup(eth);
 	mtk_hw_deinit(eth);
 }
diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 5f9021c3adea..5e1cada8ceaf 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* Copyright (C) 2020 Felix Fietkau <nbd@nbd.name> */
 
+#include <linux/debugfs.h>
 #include <linux/kernel.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
@@ -948,6 +949,7 @@ void mtk_ppe_deinit(struct mtk_eth *eth)
 	for (i = 0; i < ARRAY_SIZE(eth->ppe); i++) {
 		if (!eth->ppe[i])
 			return;
+		debugfs_remove(eth->ppe[i]->debugfs_dir);
 		rhashtable_destroy(&eth->ppe[i]->l2_flows);
 	}
 }
diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.h b/drivers/net/ethernet/mediatek/mtk_ppe.h
index ba85e39a155b..f3eb9632e17a 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.h
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.h
@@ -326,7 +326,7 @@ struct mtk_ppe {
 	struct device *dev;
 	void __iomem *base;
 	int version;
-	char dirname[5];
+	struct dentry *debugfs_dir;
 	bool accounting;
 
 	void *foe_table;
diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_debugfs.c b/drivers/net/ethernet/mediatek/mtk_ppe_debugfs.c
index 570ebf91f693..88be8145ca48 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe_debugfs.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe_debugfs.c
@@ -184,10 +184,12 @@ DEFINE_SHOW_ATTRIBUTE(mtk_ppe_debugfs_foe_bind);
 int mtk_ppe_debugfs_init(struct mtk_ppe *ppe, int index)
 {
 	struct dentry *root;
+	char dirname[5];
 
-	snprintf(ppe->dirname, sizeof(ppe->dirname), "ppe%d", index);
+	snprintf(dirname, sizeof(dirname), "ppe%d", index);
 
-	root = debugfs_create_dir(ppe->dirname, NULL);
+	root = debugfs_create_dir(dirname, NULL);
+	ppe->debugfs_dir = root;
 	debugfs_create_file("entries", S_IRUGO, root, ppe, &mtk_ppe_debugfs_foe_all_fops);
 	debugfs_create_file("bind", S_IRUGO, root, ppe, &mtk_ppe_debugfs_foe_bind_fops);
 

-- 
2.53.0



