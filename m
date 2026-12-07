Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6051D606A33B
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 12:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JjMo7cOR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou8EgkxD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GJsH3Loxqqo9k+DjZ8yzgJqIPH1Gc/CBmsx+KMbY/z4=; b=JjMo7cORt78i/4
	E1HAxlukhQPL8HtZ2m9eq31eQxBKuybD1tE8e/JlErwk5fwEKEGVJ3xRPwZuAFHrZO6xF2LoN6C9a
	rH215tvOlllLC5ckwcrn92NbnOzx/ec9SyXjt4p4l2qpNW2dB74wQmWSiQmfxT4PiDtUgj/AZvBiI
	IxiKbLFdkBRTuGydpKUatrP1chEebqTL9IWBUZbTmjoGrzneabTVcUxz4LYvB9/i7ovK8vTIzEEyA
	axLMPNM1pwr0ybIhmRISU5MPg/Zhv0eNkVgttUO3DjmYXJ0V/PtCzbLwB+0LP+Zs3+zcH/DuhPKx3
	8MMjJyq7QIwe6opAA+gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXYI-00000005Y4E-3hnQ;
	Mon, 07 Dec 2026 12:10:42 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXYF-00000005Xz6-0SMQ
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 12:10:41 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-386c336eab8so5112149eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 04:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645438; x=1797250238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJsH3Loxqqo9k+DjZ8yzgJqIPH1Gc/CBmsx+KMbY/z4=;
        b=Ou8EgkxDKXC8H65937bNcjwFV6sWpVXrNO2Qst7RIDn05J0SF/RdTAGVDhace+e5A0
         fqkV6akqsCEChrKZXH5j1LsRz4JgNXpaGpQy3EEScxCFBJaRc0rz+1lArwpMUAtyW/jJ
         l/fC9pq+BSCT0/ZEnloV639WaVtGmwjD79J60q55SUupujVpVRIM/hRJT6/dmpk5G3Od
         TUIlfF0hRUu6F28RWmq0Ez5P9mhMmE0v546qTvackqSpKgHK94KKKGFAqL/aIECrhTPx
         DKvNGO+6CQ+e0L862KrA1NN5RT4dOCr0gVSnTPGjSUVmPMboQjXvkHYCxNyH9+08oc7/
         V04Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645438; x=1797250238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJsH3Loxqqo9k+DjZ8yzgJqIPH1Gc/CBmsx+KMbY/z4=;
        b=k9TiWJSNr7Xqx0/SOrOCifArmt5xw9Bx7xvHE44phlh3t3/QZrvYDsGB2sNDu3dGzu
         6znKobX4o+JjQcX8pfhSsHPB2ekgskwdLNj+mHcfOb2zlDMhyjB3kJI6sjEzNE7YP2R0
         1Id2VnaKNO6ogtmFAzD+UAq6Jm0m0QPPW2JZqB3uS/uvIBGr60A6V+DOoOrJfHY1pzo7
         Qolhwdl9B0abEpSzVZpLLWKM9qWm2AAyDuHmjg/3fyMJQcwB1Bok0rbC7SlJsMwWfAqz
         O2RludxLwksTfhDzIrN1AbOoMs3KMcU9cJzId+t9NF1Yxx74wGmS4YSF9rhqqL6GIICa
         8hag==
X-Forwarded-Encrypted: i=1; AL+hErG/TLWmwjWsvO5rS8RSLVpD/iKB0gqj14kHgvnqr4rGrmlqsbMKHhQK0SvGlKEyqSE5srdD3N1j9nIkTBBtBw==@lists.infradead.org
X-Gm-Message-State: AB4q+uG3J3+sxAfijlbjFhz/ZEdVLPw1ImFwKShheVFkODkD5Q1JCoRB
	FF7vvuBxaTRoY/dcTN6YRn2zZS+i1pzda07Oe24kmi/zXMb2opb61ZRv
X-Gm-Gg: AZFdTZfbbhbz4M+vYiyElzdkf0foN6MBHBvny0j0Me1AF0ECA9YFpZt1AAKdKSAcWD1
	Ru9iniod/Z2y6hdR5v5SSdDfd+ueVNsSNBD+XAcgqsYvFhZe8Kww5JVl7nGrkN3LaWUmw9JAR0n
	pbJmFsddie4J89O8L6ON1SoZOkt3/vi0DW+8TH8kTu3oSecwG47x8upyEaKnESIOTK9NUnLNyx7
	30JWjK0cNmznLf8vOlaIjaUIXBlD0P49HxOkZXM9jzmcz2llNIIOyMkju5qH0dlO288is4xAbu9
	kSLCyGLwFCSr74SzqVfmT/2TOTqmc5inT/OD/IEt1Vw49YKbIsANwicXKhomYEmWCQYzvnApTGk
	x+X4Ny0fFhYwPgdBZ5fbk84pP25/furxVq8WWe6YDmOSzEPCF4+TfL5baC0XYlUetIxwztQSczV
	HaDzdrXt/oYT5TZ9VUHphWzHVouHHyy8/ilemJE7hEeVGZFiu4TxP+7P09jfAx8QjafgixG/r23
	e6H4wMAempaPoe6YxBZFwHA3cubcmv52MCDPHfK+G+SFD6BhG0lUlzqoqGnBNU3eleqURl+cvUE
	dliAhKRqn7Mz
X-Received: by 2002:a05:7300:8812:b0:385:5ea7:73f with SMTP id 5a478bee46e88-387520dc6demr11169169eec.7.1796645437841;
        Mon, 07 Dec 2026 04:10:37 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:37 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for mailbox messages
Date: Mon,  7 Dec 2026 22:09:55 +1000
Message-ID: <20261207120955.88611-4-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041039_146247_2A27A399 
X-CRM114-Status: GOOD (  23.26  )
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

From: Daniel Pawlik <pawlik.dan@gmail.com>

airoha_npu_send_msg() maps the caller's kzalloc() buffer with
DMA_BIDIRECTIONAL. These buffers are small and not cacheline aligned,
so on arm64 the mapping bounces through swiotlb. On a 2 GiB EN7581
board the default swiotlb pool sits above 0xc0000000 (0xff6cf000 on
W1700K), outside the 0x80000000-0xbfffffff window the NPU can address;
higher addresses alias the lower 1 GiB. On W1700K + MT7996 this makes
WLAN_FUNC_GET_WAIT_NPU_VERSION read back 0.0 and mt76 does not bind
NPU offload.

Allocate one coherent buffer per NPU core at probe and reuse it under
the per-core mailbox lock. With the previous patch it comes from the
NPU DMA pool, inside the window. airoha_npu_send_msg() is also called
from PPE foe_commit under spin_lock_bh(), which rules out a per-message
GFP_ATOMIC coherent allocation.

Add __airoha_npu_send_msg() with an optional reply buffer so only
callers that consume the NPU response copy it back: GET callers copy
the trailing response payload and airoha_npu_ppe_stats_setup() the
whole message. SET-only callers, including the PPE foe_commit hot
path, skip the copy.

The original version of this patch was written with Cursor (composer-2);
it was rebased onto net-next and its commit message rewritten with
Claude (Anthropic).

Link: https://lore.kernel.org/r/20260809152813.585797-1-pawlik.dan@gmail.com
Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
[chris: airoha_npu_send_msg() no longer copies the reply back;
 airoha_npu_ppe_stats_setup() asks for it explicitly]
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c  | 70 +++++++++++++++++------
 include/linux/soc/airoha/airoha_offload.h |  3 +
 2 files changed, 54 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 00f4e30550..93bd223775 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -24,6 +24,12 @@
 #define NPU_EN7581_FIRMWARE_RV32_MAX_SIZE	0x200000
 #define NPU_EN7581_FIRMWARE_DATA_MAX_SIZE	0x10000
 #define NPU_DUMP_SIZE				512
+/*
+ * Mailbox DMA payload size. Covers sizeof(struct ppe_mbox_data) (28) and
+ * WLAN TLV messages (header + payload); largest in-tree WLAN payload today
+ * is 16 bytes (INODE_TXRX_REG_ADDR). Keep headroom for future commands.
+ */
+#define AIROHA_NPU_MBOX_SIZE			256
 
 #define REG_NPU_LOCAL_SRAM		0x0
 
@@ -161,23 +167,32 @@ struct wlan_mbox_data {
 	DECLARE_FLEX_ARRAY(u8, d);
 };
 
-static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
-			       void *p, int size)
+static int __airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
+				 const void *data, int len, void *reply,
+				 u16 reply_len)
 {
-	u16 core = 0; /* FIXME */
-	u32 val, offset = core << 4;
-	dma_addr_t dma_addr;
+	struct airoha_npu_core *core = &npu->cores[0]; /* FIXME: core */
+	u32 val, offset = 0;
 	int ret;
 
-	dma_addr = dma_map_single(npu->dev, p, size, DMA_BIDIRECTIONAL);
-	ret = dma_mapping_error(npu->dev, dma_addr);
-	if (ret)
-		return ret;
+	if (len > AIROHA_NPU_MBOX_SIZE)
+		return -EINVAL;
 
-	spin_lock_bh(&npu->cores[core].lock);
+	if (reply && reply_len > len)
+		return -EINVAL;
+
+	/*
+	 * The NPU only reaches DRAM at 0x80000000-0xbfffffff; a streaming
+	 * mapping of the caller buffer may bounce through swiotlb outside
+	 * that window. Use the probe-time coherent buffer, which comes from
+	 * the NPU DMA pool when one is declared.
+	 */
+	spin_lock_bh(&core->lock);
 
-	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, dma_addr);
-	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, size);
+	memcpy(core->buf, data, len);
+
+	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, core->addr);
+	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, len);
 	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
 	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
 	val = FIELD_PREP(MBOX_MSG_FUNC_ID, func_id) | MBOX_MSG_WAIT_RSP;
@@ -190,13 +205,21 @@ static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
 	if (!ret && FIELD_GET(MBOX_MSG_STATUS, val) != NPU_MBOX_SUCCESS)
 		ret = -EINVAL;
 
-	spin_unlock_bh(&npu->cores[core].lock);
+	/* Copy the trailing reply_len bytes of the response. */
+	if (!ret && reply)
+		memcpy(reply, core->buf + len - reply_len, reply_len);
 
-	dma_unmap_single(npu->dev, dma_addr, size, DMA_BIDIRECTIONAL);
+	spin_unlock_bh(&core->lock);
 
 	return ret;
 }
 
+static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
+			       void *data, int len)
+{
+	return __airoha_npu_send_msg(npu, func_id, data, len, NULL, 0);
+}
+
 static int airoha_npu_load_firmware(struct device *dev, void __iomem *addr,
 				    const char *fw_name, int fw_max_size)
 {
@@ -445,8 +468,9 @@ static int airoha_npu_ppe_stats_setup(struct airoha_npu *npu,
 	ppe_data->func_id = PPE_FUNC_SET_WAIT_FLOW_STATS_SETUP;
 	ppe_data->stats_info.foe_stats_addr = foe_stats_addr;
 
-	err = airoha_npu_send_msg(npu, NPU_FUNC_PPE, ppe_data,
-				  sizeof(*ppe_data));
+	err = __airoha_npu_send_msg(npu, NPU_FUNC_PPE, ppe_data,
+				    sizeof(*ppe_data), ppe_data,
+				    sizeof(*ppe_data));
 	if (err)
 		goto out;
 
@@ -500,9 +524,8 @@ static int airoha_npu_wlan_msg_get(struct airoha_npu *npu, int ifindex,
 	wlan_data->func_type = NPU_OP_GET;
 	wlan_data->func_id = func_id;
 
-	err = airoha_npu_send_msg(npu, NPU_FUNC_WIFI, wlan_data, len);
-	if (!err)
-		memcpy(data, wlan_data->d, data_len);
+	err = __airoha_npu_send_msg(npu, NPU_FUNC_WIFI, wlan_data, len,
+				    data, data_len);
 	kfree(wlan_data);
 
 	return err;
@@ -801,6 +824,15 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
+	for (i = 0; i < ARRAY_SIZE(npu->cores); i++) {
+		struct airoha_npu_core *core = &npu->cores[i];
+
+		core->buf = dmam_alloc_coherent(dev, AIROHA_NPU_MBOX_SIZE,
+						&core->addr, GFP_KERNEL);
+		if (!core->buf)
+			return -ENOMEM;
+	}
+
 	err = airoha_npu_run_firmware(dev, base, &res);
 	if (err)
 		return err;
diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
index 7589fccfee..16a988ad74 100644
--- a/include/linux/soc/airoha/airoha_offload.h
+++ b/include/linux/soc/airoha/airoha_offload.h
@@ -173,6 +173,9 @@ struct airoha_npu {
 		/* protect concurrent npu memory accesses */
 		spinlock_t lock;
 		struct work_struct wdt_work;
+		/* Coherent bounce buffer for mailbox cmd/rsp */
+		void *buf;
+		dma_addr_t addr;
 	} cores[NPU_NUM_CORES];
 
 	int irqs[NPU_NUM_IRQ];
-- 
2.53.0


