Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC53606A320
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 02:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dfXyslQ4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJNgjTZC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=; b=dfXyslQ4yikzmHWBhb7HPi1nTG
	c6Cqrlg/YDeMOlbM5NQaYp02YqC76LLxFxOzPyRY/bIfXGGrUYxT1bfusJCLAlELdpx0yg5Qx0coc
	QA8chC1qgzhmdKuz6lurz8wp/JLhvkcpAAEYZC0zKco1s8EIPM28VXcgZ/VI0K70NBIX8Lfza7cUc
	jhEWNQY6A1OPCNxwhXwX6ZCsrke6GTzMDDO34rJhBuqOpdyIVZg0uB7U1JSUY7zGhR14WBZJyGqYZ
	JsuYKTAL2SHegwl7+vDtThVn+sgwgFPeXrrSAR0JMQhL84dz0+QoekaZW1n63JvcG3UrnvCfxkoZO
	bPmbZAGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUn-0000000FvY1-01px;
	Fri, 25 Dec 2026 02:57:29 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUj-0000000FvX5-3dZS
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 02:57:27 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38ab8092b33so5219981eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 18:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167445; x=1798772245; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
        b=tJNgjTZCJK4IW7JMbTBMg7Y3nG3lieyuLe4JaFZxzFovMPa7T9oZbg8D2bk51B1fhg
         3B5qQHcLa1lK6LuhBDGpZtT8P1tmmMp7y9RFUDeJjehgMTT1NxAEu7EH3OasJdhJGdhJ
         HIkaVRWHAAEiX+9HMm3IWPX4JCISyjWkDFecXF5ih5tB4IKIpxnFDT2C9oNeLE92wuGY
         S2UvW6XJi/LlMkklVpOS25i9QuPV/F2+gddXWj2zTeOKdjKp/ssT3bAWOQynfPOPAME4
         KnWTbxq/u60FOrRt5tEKQOKuLJR5qJIxABTqWo3s3QrKENspN4nxtCrmKBjgrPzWqLhi
         zquw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167445; x=1798772245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
        b=jgGrOzGJ51So1Dr3k1FdcdEsNyy8Pv6Gs3f3LL3xxcQjMWPG7u5m56/2spBx/g11+m
         ivjpeJdA+WiXKf/iXX5G+zFbyp4p1BjaanSeDUTLipY45ZZXOtzyJShXtA0G3MDy1nFG
         bmJFgdmysuMHdse2YeEQsxm0k2zeE0qxji6ncTeBbkr18WkTcFsF2U5emLp8Z+XSVJKS
         m9JdZ5aT1dBxNcQ87C9+1hQjDIXL0zxQxprTm45rL4v7pNjfpJlAvfZuN5qNtFwXuOZo
         ED4qanc2dlvvrlZidYg9bCoEVm8InjuYiqUAHEJhD3zJLzHG1kdIRgNn6vEaOoCxOEXG
         deYQ==
X-Forwarded-Encrypted: i=1; AL+hErG3xb144ffRkk/U2FkOYnzUHEBbrrqEpeItHWoly4EG4tS3oYjEtAgnapcgeajZM/akergD1rhAiUwg/mVMRw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFV/xYViNSfgXV0Y6EhZbPCCbwMK8cYT224OSWlIFym/CRo3n50
	vA4Emgswe7RzPkWISWH3A2c0u6qQxveMNStA8bC7jW0/DpySXXZxRK+3
X-Gm-Gg: AZFdTZcEZozs7BwoG3AHjXLG2DjzdiNlUZ+YulpsuGRF8BMVHN2vS7kBiG83iiJs9jU
	JZ9QCYzYZf6poNPHWkgaFPBNplchvp/QH42QRPshNu+Pl+3rxRIbkLAndpNCAV3NjU66ktcgf0M
	eUBf3nctUrEDdWKlJQHWE+7Q547IBwo3yHJVEfeG45kVbZZwqXx8Ir6Edzj6UNtRSvkBKyVoM6U
	oh+ifaj+x8Gg+e6qG20NTQu1MHVACpYihS/GyZF8tQ2DEdvHlLXB1nmtCFf0+q+uL5T7/tPdm8m
	aifJ3yuiFvKyxD+yg8fXKRpfS6wg96LuDqwwPmUfFyas0+vqX3nGxJc7lq0CD8sldkv3FcqzTXF
	NvXD2c5Lfo9CJnv9ccLekUxGsFg4GjcYHvZUcMI8wPjIq2G1dNu4MstjcTGqO5EEcZkdWrnPHyU
	iokPKMlNsHjNgBtFdbKVsxeW/ttxSCT+2VW0VMQ84assqgW1iB/Nq59PNjcE60JGsEOvlSvdJc+
	/9eNlCR8UcwC0bjdTtiDzjRiqkWKiOUtUH+V5kvUFVV+nJzoL3/XyQk+TNisPgj4iZFzgox86P5
	sdn17sndA16j/Meej+tcThZNzplF0j4/c0kz38CeUye63A1jZj9vDdI=
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38b278e3623mr13458752eec.19.1798167444798;
        Thu, 24 Dec 2026 18:57:24 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm11324537eec.20.2026.12.24.18.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:57:24 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Date: Thu, 24 Dec 2026 18:57:17 -0800
Message-ID: <20261225025717.103336-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_185725_985737_A2BE0C8F 
X-CRM114-Status: GOOD (  10.90  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

airoha_ppe_set_xmit_frame_size() aggregates the maximum MTU across all
running net_devices attached to a GDM port and writes the result only
to the calling device's REG_PPE_MTU(ppe_id, index). When a single GDM
port hosts both LAN and WAN net_devices and PPE1 is enabled, LAN
devices use PPE0 while WAN devices use PPE1, so aggregating across all
port->devs[] leaks a WAN interface's MTU into PPE0 (or vice versa), and
a WAN/LAN role swap (via airoha_enable_qos_for_gdm34() /
airoha_disable_qos_for_gdm34()) leaves the vacated PPE instance stale.

Snapshot airoha_ppe_is_enabled(eth, 1) once, track the maximum running
MTU per mapped PPE instance across port->devs[], and update every
enabled PPE instance's MTU register for that port. When PPE1 is
disabled, all running devices still map to and update PPE0 together.

Spotted by code inspection while auditing Airoha AN7581 PPE offload;
compile-tested against net with aarch64 GCC 15.3.0 -Werror and
hardware-verified on an Airoha AN7581 board (Gemtek XR1710G, Linux
6.18.68) by reading REG_PPE_MTU(0/1, index) across GDM1/GDM2/GDM4 MTU
updates, confirming both PPE0 and PPE1 registers stay initialized and
isolated.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_ppe.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90..f055df7 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -104,8 +104,10 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
-	int i, ppe_id, index;
-	u32 len = 0;
+	bool ppe1_en = airoha_ppe_is_enabled(eth, 1);
+	int index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
+	u32 len[2] = {};
+	int i, ppe_id;
 
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
@@ -115,16 +117,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 			continue;
 
 		netdev = netdev_from_priv(d);
-		if (netif_running(netdev))
-			len = max_t(u32, len, netdev->mtu);
+		if (!netif_running(netdev))
+			continue;
+
+		ppe_id = !airoha_is_lan_gdm_dev(d) && ppe1_en;
+		len[ppe_id] = max_t(u32, len[ppe_id], netdev->mtu);
 	}
-	len += VLAN_ETH_HLEN;
 
-	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
-	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (ppe_id = 0; ppe_id <= ppe1_en; ppe_id++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index),
+					   len[ppe_id] + VLAN_ETH_HLEN));
 }
 
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
-- 
2.43.0


