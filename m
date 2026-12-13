Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB23C606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lZf3Y6yn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VreQ/NN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3EJ1vf9J3jS14d+tkXpj1q25Amz0FkpqCM+VsDaFL30=; b=lZf3Y6yn1Hza7UnZ8nNkPnTWOl
	diA07mtlm0WtzV/mtkUmMe7RfNIN4/eLxGF8Z3A/y+swJhQNEWtFqzZDMH2yUptvWNjgH6TNH21cX
	1CKQjEFDD5uLhd4T0ausXkYMhpgQv3MQ1TV0UMANtU6J6vjU8J8BoizoocY7FXn8rGhZgVklGN8bn
	cjLFjHV/6IyUfGzmqGLuO+7Wl2siFq7FVS/cVrM8BjFFB7STaFwIRX/3wImyvQWQzJ2II5K4yGnGV
	O6XeFVW5HdpRK7yHESqj3GhVkpNwR2EKJe/VQ9562hPNH+1aWc8vuxALnNZWCiA+QwWsUvgQgz/RA
	4stavP4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf73-00000004Ilj-45pc;
	Sun, 13 Dec 2026 08:39:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2p-00000004CHe-28as;
	Sun, 13 Dec 2026 08:34:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E6FAA61850;
	Sun, 13 Dec 2026 08:34:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150898;
	b=st9+s1beLMqSSF9YqMdOWSi0ubUhwKV6ZkxsXqLWmXnfJiQt6IGlbUhXGkGW5g13ZNc0
	 wQkABLPuSrj4VD00a3PgbzpttO/dq2xhw/9kJaUNO8z7f1FliaCONULaqTm/ztEvrjqbv
	 ORh/SUwUmKOJQ+fqXV4SMo6M2I7gfLSLoeQflAXrT7+cCWgusmz97fpSqGa1KAUmJ4mGc
	 YoXfa9cuW0XgfW12pAkGgfKnGN1i7QKMRtbWM2zVOHOknPEHFruxAcvOyNtRMIMfN6FA9
	 MjqLTPelc8ptR29qmLDw1rDkeQUNfKG66/i33yY8tLF26Rn3kt14U9/7BPfL/TwjdUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150898;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3EJ1vf9J3jS14d+tkXpj1q25Amz0FkpqCM+VsDaFL30=;
	b=LQTjqf2WVPQtQxIh478ZEPupzbAt9M/nYm0GwUEfwBEReL/ybfRp/g91gOPR5RDtiWuc
	 tOvEkTMkMj3kHgs0E9wCsHsn63w8B9EXt+LqmuliYE0F4fqJo8wGTsU4k2Z3UTKFwpwX7
	 EQKRbARVTtiuZoUlTGnkDuB1qA0MJfd6uv7coJjrzW14YfKc5kQH0vWpB9iPgWgnj5NSz
	 iGoZP6JhcdlTYKZjHJ2GOB0AAekKo/2s6U/78H3naSi/hvV/VGcTo7t9eAfvuLB17X2iN
	 FnkCMJQ7aJGTDICKrneJkfeGwh72dAxmtGRZJQjHTbd3MLVhe/zqKg8nlldfHuDjYcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88BE31F01572;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150898;
	bh=3EJ1vf9J3jS14d+tkXpj1q25Amz0FkpqCM+VsDaFL30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VreQ/NN/tSqbgasNkUZvfZQD0iK2NkgPipVr04Btb67hALYo5IIAZfeLgT7jiUjB6
	 lAZwB4eDwBAQ03OljVXCd0MIQwtnW4xu2QOhaL+IgN6YAXRrUxECTciFde0c44fdYt
	 RAqR4ndtxpz+XQvhKYJXzdbeluw0SDV9rV8JEtD+S7KSYlPCuo5nuaiyVsb9onNAPJ
	 DDq9752MMuNls/tyiCdmdUUacMBPTfXbEzpHLsNHq3OeS3ObdhTpTESP9bVFBGTosG
	 /hCO2YZ3wy8hO1pAH/r+brScxZmz9GJQjUybs2p0+yRa8h+yPvYJauRKi79Qo10J8o
	 Q3gXai5G9ccyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18ECA53396;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:53 +0530
Subject: [PATCH 1/6] dt-bindings: mailbox: mediatek,mt8196-vcp-mbox: Add
 MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-scp-v1-1-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
In-Reply-To: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <Jjian.Zhou@mediatek.com>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150893; l=1391;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=7/25fpu641KzlgGBOsYcnLMblBaRK4Rs6V54sHOqZIc=;
 b=vPGGY+qZEIedOu+K5dkPQ+bmm1dRQG4fKaQMllInywlTTEgZc/KdaITqqr2fED/eLfG5C0E2j
 mz7nkVFnSHXCWxB61R6oX0k+TnuRM135lfbYB17UiFZgmfcO+cNC2lq
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has the same mailbox as the MT8196 VCP in
front of its SCP and its VCP. Add both, with the MT8196 fallback.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml
index 7b1c5165e64e..c6b358397c27 100644
--- a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/mailbox/mediatek,mt8196-vcp-mbox.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: MediaTek Video Companion Processor (VCP) mailbox
+title: MediaTek SCP and VCP mailbox
 
 maintainers:
   - Jjian Zhou <Jjian.Zhou@mediatek.com>
@@ -16,8 +16,13 @@ description:
 
 properties:
   compatible:
-    enum:
-      - mediatek,mt8196-vcp-mbox
+    oneOf:
+      - items:
+          - enum:
+              - mediatek,mt6983-scp-mbox
+              - mediatek,mt6983-vcp-mbox
+          - const: mediatek,mt8196-vcp-mbox
+      - const: mediatek,mt8196-vcp-mbox
 
   reg:
     maxItems: 1

-- 
2.56.1



