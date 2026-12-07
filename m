Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2091E606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 12:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZbwAsWIK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twWjBkui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=; b=ZbwAsWIKuokgQI
	gsw9j5VGlIJBoYqoTFJlkWF2si61DFlzYu/1iD0Gfqv4ezabhEWC4AjiwmSGT/YEmBKZgUiPrwRvr
	x3o/6IdrsJ1RFkJXq9e2Gm6CetkCe1TZl8Pw0VdAbxCvRbHM4XBhttVg+sbM2N+iwepx66egsfDK5
	oJQDYrK1Xrd4M72KAsyyg+D0+hM0XsK6L5EKOJfOP8+elx0jSCcxw+Puzn5fGnjdrlNW3Cc2BNlAn
	j4EWw/ZqshvWt9FaD4H/jvDqHvHLvHUq10yxaGbEfdOWAhmb2cN7VHAsu2CGCiUVoTjPNmdLwScWO
	9R3ku/nwJ20rUv0AmkRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXY4-00000005XsT-3UZj;
	Mon, 07 Dec 2026 12:10:28 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXY1-00000005Xqa-2EHE
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 12:10:27 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3874cf36e63so4953672eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 04:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645424; x=1797250224; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=twWjBkuiKGSF8gI92l5aroFZFuh9GCk3wAXxlsogJOQbw+nohEw9HSnwUBlBAEXna0
         v/iRM1vp5ktHW7k8fQUIep7/o6iRC0zr5JBfVGiNIq0Gps+iQ37CkspqTSddyURVubz0
         Ohnul+tPNzCSAMfwPLhMGay5kVphynmNfO+VpfHyIi5lYN+iQB8uhQlwXTkBohJZ7xjk
         eY+w0ETHLSC1nLOAZaF4KqbeQTp2cfjA5j5PaFN3pNk5pICCXfEuQKdPLdmmNn7TQtXx
         EgQGGj62U068DA3pkXROHhdek5dCG/5oHQjIeUj0tYI1YG41QW1Ev3sAowwVeSKB25AZ
         jTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645424; x=1797250224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=ggityKNcSAiLolBLJ0z+8RrEzwcmbZXI8Rb5bqUYzKb35PPNvZq7Gn3O9hpRcACpqx
         bdv3EYH/bMpJ1vQEN0nviXpeWPABYcyFFISfcko1ThZkXL0s7IIYNS13kLDJ2NjFx9p5
         wmJCIcFFvxkF3jJGybjdtU1W2Ul1Kknch4WNzm7Qg/BmS/KjLdIwy00EPzKNsTjqz+Rw
         uZg3GFRSNdQbF1jZxHF6gfmpn1imIeHhlRV4N9pwnqEzb/FuD3qCyQFi7xpQeNRhdOy+
         IFqbsb+FeXdwBwHFJV0nEglfXZMkR7Kbd4zUuzZKvACk3igZCyQoeK5hQ/zk0l/gjXri
         V6Fg==
X-Forwarded-Encrypted: i=1; AL+hErEiNuDwPRZFsTW36m+7dW+Arxa91drDDh+T+CPURmWQ1zRLmU4WaqGQLUfvKUWMRJ3MmbzTLNn0Wv8JVHm4Nw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFn+dIA+1Sp45JLepA9jUhv5dXS9fyxO8dXBtuL3DAp1TqiXVM7
	OXDxn0lH7A/wpf2v3QDiqsEiDA6hKqhEqRr3J9vvBhgUBbXa+4ixrNqm
X-Gm-Gg: AZFdTZePIFsSNrDu4a2W8HD8oKVdXlOGAH3IWlLmi/tMfoCN8+qvO9D8VWYVAb6IyvK
	KwajiaS7/zp3xLiT5fdfO7wmv4XjiM4NJ17HPsRczRwGMs5AqWkj3ntwrUNOvsD/Arc6tzz9N+C
	hXH9TOiAmJvtYGp3UXEnNOvzm17mm4eF1eoMYzMGkdeUTDwksW45/4QCyzmateyCYLpDTwbvgwM
	4XUmAl/jkhcu+Z62Cxw+jRLBbm8lNqnqgxAEyaZS/VEHC/LGayOHMs8OTMHmmjz6ifJU9El0+IL
	F18rkF10pr96R/cFSfOLYP4Q/sl1anV7CAq8hMb0N25udRMp8UblgM3ZfyUM8un8gEtZXdsV6D8
	pzTkBR9FUmn3J4NqtYOs8CDzemXja6cPauuTKXIDQx/q55w/omrGv1n2mzFSahkeqLS6NMnuYoF
	GmA+ou+iringERijvKddCl+6/eAAO3EY6pLJ0/wRxDKRLSTwwDDbat1SGtgCW4+VM3jqCBZgqhf
	+EueiXvdKUf+JMtgc+pMKS2j6t5OWxrsNOlU/IcjmOAag76UreurItggHxFDsnVcJDxLUEtkzjQ
	AWQisYV4Lx0=
X-Received: by 2002:a05:693c:8959:20b0:386:a193:7eeb with SMTP id 5a478bee46e88-3875217eccamr8834685eec.30.1796645423531;
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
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
Subject: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Mon,  7 Dec 2026 22:09:53 +1000
Message-ID: <20261207120955.88611-2-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041025_565469_DCA5BF0F 
X-CRM114-Status: UNSURE (   9.69  )
X-CRM114-Notice: Please train this message.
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

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB. Allow an optional shared DMA
pool, after the firmware region or after the WLAN regions, so coherent
buffers shared with the NPU can be kept inside that window. The
firmware region stays first for existing users.

The original version of this patch was written with Codex; it was
rebased onto net-next and its commit message rewritten with Claude
(Anthropic).

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
[chris: allow the dma region without the optional ba region in the
 WLAN layout]
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 41 ++++++++++++-------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b4..85d1b2b58d 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -42,22 +42,35 @@ properties:
       - description: wlan irq line5
 
   memory-region:
-    items:
-      - description: NPU firmware binary region
-      - description: NPU wlan offload RX buffers region
-      - description: NPU wlan offload TX buffers region
-      - description: NPU wlan offload TX packet identifiers region
-      - description: NPU wlan Block Ack buffers region
-    minItems: 1
+    oneOf:
+      - items:
+          - description: NPU firmware binary region
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 1
+      - items:
+          - description: NPU firmware binary region
+          - description: NPU wlan offload RX buffers region
+          - description: NPU wlan offload TX buffers region
+          - description: NPU wlan offload TX packet identifiers region
+          - description: NPU wlan Block Ack buffers region or coherent DMA
+              pool for buffers shared with the NPU
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 4
 
   memory-region-names:
-    items:
-      - const: firmware
-      - const: pkt
-      - const: tx-pkt
-      - const: tx-bufid
-      - const: ba
-    minItems: 1
+    oneOf:
+      - items:
+          - const: firmware
+          - const: dma
+        minItems: 1
+      - items:
+          - const: firmware
+          - const: pkt
+          - const: tx-pkt
+          - const: tx-bufid
+          - enum: [ ba, dma ]
+          - const: dma
+        minItems: 4
 
   firmware-name:
     items:
-- 
2.53.0


