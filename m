Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962BA606A32F
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sjE6hKQV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMhwcMe2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x1Au6nQlbI4AbFTG7AjouECClUUh4oH8I4ENsc4upGA=; b=sjE6hKQVZyrZR67i/29Esvam9Z
	GO1WpVVwA7Z0vqjYOpdvCmUPbzxKS070Xy+wjfExlCKCopg61/l9uZ9SODV95BgdxLSlFPYzUsmsv
	+1mgxjl8gzNSwtX4C6E3Kkmg62CS4nLJUgl5+TmznG4s3OfjFYvUDA+hV8k3CiFXF0YQX2LA4Qqv2
	CrcHAoVJ8P+YnVHxW7jSRKDyyycgRSUkVceotnOrVipoWx+Jm/Iyo6JQNgSTTqjvNlEzmID/5Ybw0
	hDVqN6F2D0jPoYClsg8GdO3o0xL5GvOZwPpa1vvKNtJ7QT1mKBdVpVFF3GrS6qMKjlE8J9GlTVeXK
	pyLHd2WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf4x-00000004FLg-05wi;
	Sun, 13 Dec 2026 08:37:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf29-00000004B8A-0vhi;
	Sun, 13 Dec 2026 08:34:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3C2E45056;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150856;
	b=PUJ2+hzeENSi2cSlBHGIGHQCtZHetQxOu2+Yu+eA9skEfUYvhRhSVRjmn0NwmJrlBpIO
	 EXhyt7PSi1f84XMNsnOURui9I0WmWTaVdm0CPskEy0P1kMo8EEqU2f5CDM5TT6l7kKVHM
	 FFRkJLcZ4VFD6noC/H613ZAoTnlcdP92yEAIDhMwdS4FLv9zX5nX7qgoQxQiNbDA9e/Hu
	 CWU1Ksq9Emtjsap7yjeWlmBYdJ6JeTI2SI+Qu8YZIQ8fe2b+KgFGN7rVucbQuzdY1q3jb
	 Wgp0cJksj0PtRC6nbuF9HdBIEIxWtDCQZHyM2QCWfN3ViR0ZxUc9WOr8la5UYRVxmhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150856;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x1Au6nQlbI4AbFTG7AjouECClUUh4oH8I4ENsc4upGA=;
	b=hDx7673f3NP2a8wMhNYBRpqYNqKjrx8qeQuMHafWBl6tDPRdPjOrBYAgx3CiKxceG43l
	 /NZ2/ubQLbuWUZeJ9WDJg6bpcdqcHBPJrjKk1bnQ8FQGzMDoa/b5x0qYE+g5PRmKuw7Ea
	 LQd/kun8AjUGErEoscoRSfwoORLniiJk9N1Rd8O05+AuZIfVNUvG0cOdqDnWSK10m80V7
	 5zGNWD8nNGVSXV3GcqxQLPn6DnonWYGUFycCzpihwUgRyRlOrmf7A9EqgsKO5yXFwDUrp
	 z+ym/zZ831JeWE3x5jtyNvOK8tMjQPKv4i/pNT10VSdnt1pEE2B5IGtgcJx2HlMSJAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35AE21F01566;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150856;
	bh=x1Au6nQlbI4AbFTG7AjouECClUUh4oH8I4ENsc4upGA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bMhwcMe22Tj1dUQ4jBQFe6zWPd3MGFhZCqngxzT6tXOv9HUCnrU6/QsyNYDrGoEQV
	 y1YNn2Z0eChTTLW+EHaTh/BDIDP4ukZ7YCx7EDYkNQWOHfy7kDlb73zzo4vkjyjvxw
	 FacSUw4SENrQyx7kkBfiSxH2vy3TG9MhOaJHtFwBF6lv35cK7Ofnfh/IjzKhafFGB7
	 eVq4doqzSjRQ7UFk6fqZmLGvh0L5TPu1AHuW1DMkh8iHbs+zSE/cnCR3n2wYIyAeH3
	 WL2zuvEIRw70sEEIJmJSAyq30QZr2/NSFAxs0u8mYv9Atc9u4ki2l77Gdg48jRv573
	 clDOSWtzeDaJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B683753341;
	Sun, 13 Dec 2026 08:34:15 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:15 +0530
Subject: [PATCH 1/4] dt-bindings: rtc: Add MediaTek MT6685 RTC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-rtc-v1-1-f47b95696e4f@yahoo.com>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
In-Reply-To: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Eddie Huang <eddie.huang@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Lee Jones <lee@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150854; l=1355;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Nc7d5a0LDhmoKZSsY+dwTYVsA2CbiaJu5K+9s1Tw9k8=;
 b=ZfzlKe4bw6o4/X3YljEg0Pt5mFZGMFiDSnwVB9236+txxDSCImmt7auyxVVVrZl90lNQwG+54
 pW41OPpNAfwCQYLKSo+8wNGKHcLy3gbA8W81aAB+d0R0kCSvplT49lr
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

Add the RTC of the MT6685 SPMI PMIC, a child of the PMIC node. Two of its
battery backed bytes are exposed as nvmem cells.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/rtc/mediatek,mt6685-rtc.yaml          | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/mediatek,mt6685-rtc.yaml b/Documentation/devicetree/bindings/rtc/mediatek,mt6685-rtc.yaml
new file mode 100644
index 000000000000..b02bc6099018
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/mediatek,mt6685-rtc.yaml
@@ -0,0 +1,35 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/mediatek,mt6685-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6685 RTC
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The RTC of the MT6685 PMIC, a child of the PMIC node. Its spare bytes are
+  exposed as nvmem cells.
+
+allOf:
+  - $ref: rtc.yaml#
+  - $ref: /schemas/nvmem/nvmem.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6685-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+unevaluatedProperties: false

-- 
2.56.1



