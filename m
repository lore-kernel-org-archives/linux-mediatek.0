Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA4C606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 11:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dW7CHOOA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ga4DD1b4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rNh9ZZFhBmOwJR2C4u9daItwMJ6q4Gg0FGvbGcW19h0=; b=dW7CHOOA1cI4v25Ya3Yd2oL7we
	Ed0PG7JcONEywKJc2cjXsxBoAtL6q0QMsF2WL+z7nmXIxOQQaf13u1jiClpn7xeFNrWeHllNp9O0Y
	KuNXg326j4sc20W8pGWCnEYQvxdEUq6IeQYODBRE8+IV0b61LxEbZbFVddrcQYYCUW9oNZhcpHEfP
	vM4/Kc1E05aWYkFthVFPrb0M1ifeOPOD8LkKiT9qM1LqMtnoQGZJXVsSV0zg1lw0qjwecB9zlk4Ix
	Uh3glk/WlZ6OfhkOm3wQY2NQd4MP4wZHZbLbK1U/Qmmb6e8NKLfs60WNXhvG2HB+drN+ZaZPJFrrL
	DCNXcObQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG2p-0000000BtFX-3rBR;
	Wed, 09 Dec 2026 11:41:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG2n-0000000BtFI-2ml0;
	Wed, 09 Dec 2026 11:41:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0448562266;
	Wed,  9 Dec 2026 11:41:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816468;
	b=GFq4k0LIIL0f8qQF+2fVFthEUg4eLcDyIp8SXNhgkgu/jgCjRcOQ+NnQiyfjDRH31OPJ
	 /aPrwqUIBp9eDhW5oIsb+Ir+igmw+FDE3aO+vPZ/53tXya7m3RThO/mrcQbKo8OgAsBhE
	 z9Bz/SFYBOXEWTj2PQ51yg5GqRzwcw3NrWyNweYte23Hk7Ao33SVaAZhT1Ui7Kikp77GE
	 YolCk3ZhE9WsKl1Aum5REr4UsOEb7LngbTlv8XiYwJybitu5BKdiHLEqFE99B7jDcJRsP
	 tLSI2jw9/tzy1xLa/E5nnmZaQtZiC/QGKIKcZlpSPMSvqFbfU5WiLPWpxsZor3m6oSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816468;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rNh9ZZFhBmOwJR2C4u9daItwMJ6q4Gg0FGvbGcW19h0=;
	b=yU3f+RQngGynvIN5WpNtF1yVLEG9Tq1ZCBYfM1HTz2uOsXaME01999za+VorxoTwKxFF
	 JYBwbh1tXs8zt/WhnUYbAV7CIdp1Wm/MXxBczj7zU2HFX3g/aGjEOvb7eugJD/3ml+GrP
	 5wa9w5ahM8UPz1IymFiHYoWuG3ey9IyDGm5Cf+x/zgCkkKqZySkFcJbZsjaNbECICYkhX
	 kI2CWcrl3gIVpdqKtrBlpKhtg0qLE6/cKpnHz/dKqmNrqfLrdmu0eoqbhgNYTM0fwRoNs
	 np9AZtNCYFK1hGpXBYOLbBqzpnMxLaqya8k0Mm7AwlrGBevCnobNJY9pOgoHp7YcKJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41E6F1F0092B;
	Wed,  9 Dec 2026 11:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816468;
	bh=rNh9ZZFhBmOwJR2C4u9daItwMJ6q4Gg0FGvbGcW19h0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ga4DD1b4fLWisWz4YJ5ptpw6iTPX/+7PH386dBFu/c3Wy2irHHij7CSTHTZ9/FH9A
	 f/ymKj1K3GOP4FPIlPSdq26GKxuI651CFEr7zVsMYC6hQgrmiStRb4n+XjvcdlB+0y
	 I5NuOKX42cPJJL7TOWixbt5UhhY6SbiPG8fqFgw8JFscdSjKxVocQeuTv8t89DfLNV
	 c0qnILSRQaH/JCkr7YjD9V9y/Rb2uTJJ043Zy0ebxbmE24Nib98ePhqUanGPq83Pec
	 mp9BA36L7U4aaPTawP6xAgCltdfPXKUn4ryrnSTpMGv5pqmYUjUYrxeYj7UYgGYJpd
	 ohBgXUE367Z7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97979518AF;
	Wed,  9 Dec 2026 11:41:07 +0000 (UTC)
From: Congcong Yao via B4 Relay <devnull+congcong.yao.mediatek.com@kernel.org>
Date: Wed, 09 Dec 2026 19:41:05 +0800
Subject: [PATCH] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com>
X-B4-Tracking: v=1; b=H4sIAFA+GWsC/yWMSwqEQAwFryJZT6C78TtXGVw43VEjqENHZUC8u
 1GX9R5VOwhFJoF3skOkjYXnScG+EvB9M3WEHJTBGZdbZwosbVmhjIyzLEFPbPmPoaG0MK1PTZ6
 Bqr9IOt/ZT/2wrN+B/HK14DhOSvt+rngAAAA=
X-Change-ID: 20261207-8189-smi-ostd-id-fix-dae470fc4065
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Congcong Yao <congcong.yao@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816466; l=3084;
 i=congcong.yao@mediatek.com; s=20260722; h=from:subject:message-id;
 bh=H5/wmrXfvv0aK/N6qBeZZ8xpLR8lodQPeOjG8ni8EPs=;
 b=rRkykhKlLlpHsMhQ3IkOu8+G+DsJcMPjkZcst2yXVkHsXsjvkECBhK5RdWTREg9TpHiponU4v
 3p4Pb9FSn4CCQ/dnImD6bNsvMy+b37Lq0i7DS1ut9Xy/hr8wjFKmCok
X-Developer-Key: i=congcong.yao@mediatek.com; a=ed25519;
 pk=tIrmGxKQQxnfyb48iCCd19063tppPj89U3nupGYAIxg=
X-Endpoint-Received: by B4 Relay for congcong.yao@mediatek.com/20260722
 with auth_id=889
X-Original-From: Congcong Yao <congcong.yao@mediatek.com>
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
Reply-To: congcong.yao@mediatek.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Congcong Yao <congcong.yao@mediatek.com>

The MT8189 memory port binding assigns IDs 0 through 12 to its
13 SMI LARBs, while the OSTD table uses physical LARB numbers.
Index the OSTD table by the binding IDs so that each LARB gets
its own settings.

Signed-off-by: Congcong Yao <congcong.yao@mediatek.com>
---
The MT8189 OSTD table uses physical LARB numbers as indices, while the
memory port binding assigns contiguous IDs 0 through 12 to the 13 SMI
LARBs. Reindex the table so each LARB selects its intended OSTD values.
The per-port values remain unchanged.

Based on commit 29beb21c21ad ("Add linux-next specific files for 20261204")

Changes in v1:
- Reindex the MT8189 OSTD entries to match the binding's LARB IDs.
---
 drivers/memory/mtk-smi.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/memory/mtk-smi.c b/drivers/memory/mtk-smi.c
index 5ec277fea04f..b66292fe2f7f 100644
--- a/drivers/memory/mtk-smi.c
+++ b/drivers/memory/mtk-smi.c
@@ -426,24 +426,24 @@ static const u8 mtk_smi_larb_mt8189_ostd[][SMI_LARB_PORT_NR_MAX] = {
 	[0] = {0x8, 0x20, 0x20, 0x20, 0x20, 0x20, 0x10,},
 	[1] = {0x8, 0x20, 0x20, 0x20, 0x20, 0x20, 0x10,},
 	[2] = {0x7, 0x7, 0x4, 0x4, 0x1, 0x1, 0x2, 0x2, 0x7, 0x7,},
-	[4] = {0x2f, 0x1e, 0x9, 0x1, 0x1, 0x1, 0x1, 0x2, 0x2, 0x5, 0x1, 0x17,},
-	[7] = {0x20, 0x2, 0x1, 0x1, 0x1, 0x4, 0x2, 0x1, 0x1, 0x2, 0x3, 0x2,
+	[3] = {0x2f, 0x1e, 0x9, 0x1, 0x1, 0x1, 0x1, 0x2, 0x2, 0x5, 0x1, 0x17,},
+	[4] = {0x20, 0x2, 0x1, 0x1, 0x1, 0x4, 0x2, 0x1, 0x1, 0x2, 0x3, 0x2,
 	       0xa, 0xf, 0x4, 0x6, 0x5, 0x1,},
-	[9] = {0x6, 0x3, 0xc, 0x6, 0x1, 0x4, 0x3, 0x1, 0x2, 0x4, 0x5, 0x2,
+	[5] = {0x6, 0x3, 0xc, 0x6, 0x1, 0x4, 0x3, 0x1, 0x2, 0x4, 0x5, 0x2,
 	       0x4, 0x2, 0x3, 0xb, 0x1, 0x4, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1,
 	       0x1, 0x1,},
-	[11] = {0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1,
+	[6] = {0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1, 0x1,
 		0x1, 0x1, 0x1, 0xb, 0x1, 0x4, 0x6, 0x5, 0x6, 0x1, 0x5, 0x2,
 		0x9, 0x5,},
-	[13] = {0x2, 0x8, 0x8, 0x8, 0x4, 0x4, 0x4, 0x4, 0x4, 0xe, 0x4, 0x1,
+	[7] = {0x2, 0x8, 0x8, 0x8, 0x4, 0x4, 0x4, 0x4, 0x4, 0xe, 0x4, 0x1,
 		0x6, 0x6, 0x2,},
-	[14] = {0x1, 0x1, 0x1, 0x20, 0xe, 0x4, 0x8, 0x8, 0x6, 0x4,},
-	[16] = {0x1e, 0xc, 0x2, 0x8, 0xe, 0x2, 0x1e, 0x10, 0x4, 0x2, 0x2, 0x2,
+	[8] = {0x1, 0x1, 0x1, 0x20, 0xe, 0x4, 0x8, 0x8, 0x6, 0x4,},
+	[9] = {0x1e, 0xc, 0x2, 0x8, 0xe, 0x2, 0x1e, 0x10, 0x4, 0x2, 0x2, 0x2,
 		0x2, 0x2, 0x4, 0x2, 0x4,},
-	[17] = {0x1e, 0xc, 0x2, 0x8, 0xe, 0x2, 0x1e, 0x10, 0x4, 0x2, 0x2, 0x2,
+	[10] = {0x1e, 0xc, 0x2, 0x8, 0xe, 0x2, 0x1e, 0x10, 0x4, 0x2, 0x2, 0x2,
 		0x2, 0x2, 0x4, 0x2, 0x4,},
-	[19] = {0x2, 0x1, 0x3, 0x1,},
-	[20] = {0x7, 0x7, 0x3, 0x3, 0x1, 0x1,},
+	[11] = {0x2, 0x1, 0x3, 0x1,},
+	[12] = {0x7, 0x7, 0x3, 0x3, 0x1, 0x1,},
 };
 
 static const u8 mtk_smi_larb_mt8192_ostd[][SMI_LARB_PORT_NR_MAX] = {

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-8189-smi-ostd-id-fix-dae470fc4065

Best regards,
--  
Congcong Yao <congcong.yao@mediatek.com>



