Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56C2606A31A
	for <linux-mediatek@archiver.kernel.org>; Sun, 27 Dec 2026 18:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BGrQBzGQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSGpb5C2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=; b=BGrQBzGQkSxAhC4KTJ5ULHzpHP
	HMFlTIjePcaS52DE3whie/FQeCz+3VeikxzLWYc+c8nAAcMXl5m3AVizJB9jGLUYZTOLJdRVm+Pa+
	DUYMkEN3OpZPT/yP57Qp231WExsd3Td9mCLBtMpZ1OVCd8iyfBb7b5wn1tCTzNaH8ltQeaOuMRitT
	IxcXMDEMTGWbG4iZR67JITQQnK5CVk5KU1BRXTMPBAMyw4kK2yRHCZ65c3JelB8u8AOQNG5od40TV
	5IG3Mc9q5FiQiedblSXW3qenSvoFfhE8JuTnoXIjJMC8BuUHUShk0yteLp6spLWsr0B2i2bKViDzM
	cYwnVUqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZB-00000001Aho-2X6s;
	Sun, 27 Dec 2026 18:01:57 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsYy-00000001Ad8-0djJ
	for linux-mediatek@lists.infradead.org;
	Sun, 27 Dec 2026 18:01:46 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8072590eec.0
        for <linux-mediatek@lists.infradead.org>; Sun, 27 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394503; x=1798999303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=;
        b=oSGpb5C2WbIzT3rO8vyC98JvFvCHzY4lK61O2li4Kcvvg2uVcRX9A3fZB0+1DQlEwz
         j0zXZHavzcCgIihkUZ9wAh2nDdce1ByNt6vc6+lIqsvEpMlJRTxeV11ZvVlqzweyluiC
         NkVzkekMraAA1NyPGucOsMfxHk7is+PUYTeGdS5nioRxSIznPJQw/Wq/6rJisdFSLj6i
         rSrSD7ymqm1SXtRrMEWo+/LK2qRTc1GEtyFRJWZSnq0pB9ZcWf9Z3zKLkhMVSoalhVnG
         65yK5r88tTPLkpnh47BKhrCqLpid8EJoPp2P4RTTEtPDEJz6lnOTWzcgEv7FwbYMb+JA
         IGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394503; x=1798999303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=;
        b=Md4jYaiW5+2aaMTOOBp9VovhsCZ81tPqeG7ezJ9eZGX7GjMWbZ4WQKviSDVqk2SCmv
         Wt8tSlYAHmlI/5EwQ893WHR9LzD0DrKUGhZchPa1lKEFzKHW2tm9bBctBXSaKvuzoVqB
         n/FbgH2jeHdQqA89PEipfCJPv6aZ/ELc5w/Byybv7c5xt+fg/Sq8nh+hg37PpO/oZkVx
         Z3PcBdyLLtS8ifu55McV4U+bEdN1WK0A4UMxGI/LuIKv0xK+MFffDNJo2tM/qloVgIFa
         ZBOSLgBTo5Bacpy/603hFDTBxw9kP7qN14+VgGumNtzzmi/u60kOvolEnFsNSBLt7aRe
         oWUg==
X-Forwarded-Encrypted: i=1; AL+hErEVGCnNjt5P75xc5afajHdDyppxkX2ojwgUMKPaX1zMv9MIJydscLpbz1Sjk3kdq6yQ2HlvG3Vyd30CYCJjgA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGthVLWS8lDXVBLB8e1oEFtxEwNcG2CzGahCAdg490e9/PhRIZI
	OInZDaLoHgWjI9hHEal2yy824QULFmTjEDHkkBFraPff2k5zzyBQxXde
X-Gm-Gg: AZFdTZenikYsuXkX9mk0wy6H9Uh5RQbSqGBQodcIS8l68VVY1yPkxRpOLUrcFg8kxhz
	aEIsOV3whuDfPDR8mGRUKjYhp4UPLL175U8kroUh5gYl3FeFjuB7Nn3zkpYC4+/k1b2G9LRfTTa
	hszZuP7HVOUIzCw0Moh7+dL5ep0a3QmbwqOHkK1rUZtT7lyFrDaPxZ7MDeBuinH0+LpeflHwdiz
	DZ6K5M2O/JMO2pzS71MFVGmCYu+I5DUxcrTeJVJZq5/r+BAOXYrA+TBSPpo2MeeXKybg9EP1Pkz
	SQkHZcFXBZ/bNlCmW3ku4MaV3QR0qGqr7N8mc3pGI6pJ+WJ7jNMa7OsQoTcoGqJZ4Pk1SuG9zaN
	uTpMvYmRSB1ube/vybFxX1/FLVJgMMihIOBq9e+f3nzE9t2JFUO/ODPCSjepRlS2ignbubKpGnp
	uw16PwgK3DGLJBa1iCWKwZ12e1VV1KZSmg4OqCq+5oy4Q7s2pyfMsWou7VxvMF2e3nztIy0Vvn4
	KQ8KrY5rF8UTAo6/XajtazIhhgdchSXg4sL4Nr9jDiMwHjzGRd7HKqClEK/MgHvsAUryjEWSSiJ
	5A1Rji1gbV2Ag/byHhZeufPGZTqI/MGoMXnDsQQbGWLlNMDFgrS8Q9M=
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr28127963eec.31.1798394502903;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm84192936c88.8.2026.12.27.10.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net v2] net: airoha: ppe: program egress MTU across all PPE instances
Date: Sun, 27 Dec 2026 10:01:36 -0800
Message-ID: <20261227180136.75068-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_100144_206633_B3CD63F1 
X-CRM114-Status: GOOD (  12.86  )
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

Each PPE checks the length of forwarded packets against the MTU
configured for the egress port in that PPE.

Commit a7c6debfec17 ("net: airoha: fix max receive size configuration")
replaced the initialization of all egress MTU slots on all PPEs in
airoha_ppe_hw_init() with per-port MTU updates. However,
airoha_ppe_set_xmit_frame_size() only programs the PPE selected
according to the calling netdevice's LAN/WAN role.

On EN7581 with PPE1 enabled, packets received on WAN enter PPE1,
whereas a LAN netdevice only programs its egress MTU in PPE0. On a
Gemtek XR1710G (EN7581) with GDM2 as WAN and GDM4 as 10G LAN, the
MTU for GDM4 (slot 7) remained zero in PPE1 after NPU PPE
initialization, causing WAN-to-GDM4 traffic to fail hardware
forwarding with EXCEED_MTU.

Program the egress port MTU on all physical PPE instances. Read
sibling MTUs with READ_ONCE() to pair with WRITE_ONCE() in
airoha_dev_change_mtu(), and serialize the scan and packed
REG_PPE_MTU read-modify-writes with a dedicated spinlock since
airoha_ppe_hw_init() runs under flow_offload_mutex while netdevice
MTU/state updates run under RTNL.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
Changes in v2:
- Program the port's egress MTU across all physical PPE instances
  instead of aggregating MTUs per PPE. Hardware testing on EN7581
  showed that the ingress PPE checks the egress port's MTU; with GDM4
  used only as LAN, v1 programmed PPE1 slot 7 to VLAN_ETH_HLEN
  (18 bytes), which still triggered EXCEED_MTU on WAN-to-GDM4 traffic.
- Read sibling MTUs with READ_ONCE() and serialize the scan and
  packed REG_PPE_MTU updates across RTNL and flow_offload_mutex paths
  with ppe_mtu_lock.

v1: https://lore.kernel.org/netdev/20261225025717.103336-1-yyh94306@gmail.com/

 drivers/net/ethernet/airoha/airoha_ppe.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90ec..b50f16083 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -20,6 +20,8 @@
  */
 DEFINE_MUTEX(flow_offload_mutex);
 static DEFINE_SPINLOCK(ppe_lock);
+/* Serialize REG_PPE_MTU updates across RTNL and flow_offload_mutex paths. */
+static DEFINE_SPINLOCK(ppe_mtu_lock);
 
 static const struct rhashtable_params airoha_flow_table_params = {
 	.head_offset = offsetof(struct airoha_flow_table_entry, node),
@@ -104,9 +106,11 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
-	int i, ppe_id, index;
+	int i, index;
 	u32 len = 0;
 
+	spin_lock(&ppe_mtu_lock);
+
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
 		struct net_device *netdev;
@@ -116,15 +120,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 
 		netdev = netdev_from_priv(d);
 		if (netif_running(netdev))
-			len = max_t(u32, len, netdev->mtu);
+			len = max_t(u32, len, READ_ONCE(netdev->mtu));
 	}
 	len += VLAN_ETH_HLEN;
 
-	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
+	/* Each ingress PPE checks the MTU of the egress port. */
 	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (i = 0; i < eth->soc->num_ppe; i++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(i, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+
+	spin_unlock(&ppe_mtu_lock);
 }
 
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
-- 
2.43.0


