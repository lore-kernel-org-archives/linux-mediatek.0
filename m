Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C178606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PDRODJ/t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7k6BTig
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y1VogwVYwqVWV8QBIhFtXEAQ80oGA7g1ut4QUDAuD+s=; b=PDRODJ/t+HYjgTD2tmE0cC416v
	FI0K2sdz+Qh3dxU0X8hi4/onHFec941Yr7sWu2teGNsWt/e5llmFplBNow47o/ztmKd85PWqgwUdN
	emDxHJIRxFHJxFOLT9fHGYgdVCZb9MP4Vn5SuPH6iObUt7XTUHYtJIeUj8fjLZB4FkYMC21k0kKlr
	Ux6mV8oFTQ4r1o9ZuRF4lzXiwS3GAZ7GVy/5iYi6wEAAKKgeoD7QVFKl0M7AbX+UTOodkr4byl+nM
	pLyp2a+4Xd9XCD2sr5u29MGdMDNOXVY/1aKOc0EcIYsnLmFx9eTnuazMXGNUM6cg24SUtlO4I/8ue
	brq0FPkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf79-00000004J0N-2VCy;
	Sun, 13 Dec 2026 08:39:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2q-00000004CKG-3a7L;
	Sun, 13 Dec 2026 08:35:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81D4043D62;
	Sun, 13 Dec 2026 08:35:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150900;
	b=nVkp1EVBw9asZSW2fT6Hw5qqHgWMK9t4KzkPqc4QN0KstX/bJ8nHNgnXBGrfniAzyLRH
	 yLGQHFuErHcadC+w57mZXnaEAoSE+SsKR63jhoCIYaXswVYBwhy1I9zsOo51F+myUdVrI
	 82Dg0OQ3EQ56LVmHXySc8aNXNTbTOHJXVls/WHw04251qGKPqEngvaXu2lQ4C7w3lumxb
	 pZr57CZfXpnCBitqZmQiTXGXubv48evJN7VtBXj6PpSf5GIdrhdtykAQgqG9smggd5lIs
	 s+k40MI3hUU/dAxJEoBeFheX2hw/UEpop79LMlQmMhp7r7o+pt4bJZLmM+Armw4uMWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150900;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y1VogwVYwqVWV8QBIhFtXEAQ80oGA7g1ut4QUDAuD+s=;
	b=PW6/++thFxVHZrR0f2PxxEk8GQX3BzR0t/7v+NEG7P+56Q1HxTE3HOQhuS1V2ZuTlMud
	 kuYARhZPdqDYfqa0ZecckRSaza6FimeJ4TjfAZtpa7OL6JeLbf7MDatAmo9sZQ1QG0Kh5
	 A3x6up2z6axx/pfInKFb9Yrav9e844WhnTi1hFLD7t6Hbz9waqTcUHMKvaqc8T8Ji2ipj
	 ZX9JhxfLewkiC0QKOpI0K7fqzEDlV6zdCI14/CnpOrWP7AS6OgPsEbFymvEFJSj2PXQSv
	 jH9SO0XryZJ+8oRNcQca62yZys/hRyfwGiZrH8DDZFjfqz3asi0FHGhUXSBkJV6SBaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2D631F01D60;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150900;
	bh=Y1VogwVYwqVWV8QBIhFtXEAQ80oGA7g1ut4QUDAuD+s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q7k6BTig0loTouMpQGgMiu0ylODTNzkFrTZ5iVghUAZ4aZWkd1ZTsc2lpHuygC4uZ
	 edgqw2u+2OnOnni4nqZXt7msDa4u8oisQhypiKrKWvxBoRoAyhCBp0O9foMwWjMJQf
	 h0DN5okpQPqSX8TIOVR3J4Scyqa+5QgWEf2i0TDQbLDBFTkiuVkSnreJppEwdby33i
	 TTQv7gOx+Grg88KZvo+rHvCfZd1F6fJhdn5eZK6gxDD0WDIm4b19CsNoSTNKt+Rh7s
	 NhCpChxtUqxXGyJI/e+3XAZbklhYmG5BNpgfDq4g3tu0PpvlkMhussIPK99mdN/SSR
	 aPcZz3DkUakqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B1945338A;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:54 +0530
Subject: [PATCH 2/6] dt-bindings: soc: mediatek: Add the MT6983 tinysys SCP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-scp-v1-2-c971ecd4f07f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150893; l=2867;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=RiQWncVaZtQRzp4ue05IdD/t6ClfjH4Vltd2o1nw/dc=;
 b=tETY1dBF5uEebgxpDX7qEMKRzaasLbTo/jZSRAloxXwzf7ww7pPiQJVZggvFYB1qBDt32SFvQ
 p1lBuYdaslFCCEXiMM1dNB7l0kvnIy8q9goeJdd9uiJisOGXIpckR6z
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

The System Companion Processor of the MT6983 (Dimensity 9000) is a
RISC-V core running a "tinysys" firmware installed by the bootloader. It
talks to the AP over mailboxes and shared SRAM, and hosts features such
as the sensor hub, described as child nodes.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../soc/mediatek/mediatek,tinysys-scp.yaml         | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml b/Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml
new file mode 100644
index 000000000000..9a88aa42eccf
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/mediatek/mediatek,tinysys-scp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek Tinysys system companion processor
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The Tinysys system companion processor runs RISC-V firmware loaded by
+  the bootloader. Linux requests startup through the secure monitor and
+  exchanges messages through a set of mailbox banks.
+
+properties:
+  compatible:
+    enum:
+      - mediatek,mt6983-scp
+
+  reg:
+    maxItems: 1
+
+  reg-names:
+    const: core0
+
+  mboxes:
+    minItems: 4
+    maxItems: 5
+
+  clocks:
+    maxItems: 1
+
+  mediatek,infracfg:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Infracfg syscon containing the AP-to-SCP awake request registers.
+
+  sensorhub:
+    type: object
+    description: Sensor Hub 2.0 service running on the SCP
+    properties:
+      compatible:
+        enum:
+          - mediatek,mt6983-scp-sensorhub
+
+      memory-region:
+        maxItems: 1
+        description: Shared DRAM region containing the sensor firmware data rings.
+
+    patternProperties:
+      "^(accel|gyro|magn)-mount-matrix$":
+        $ref: /schemas/types.yaml#/definitions/non-unique-string-array
+        minItems: 9
+        maxItems: 9
+        description: Rotation matrix from the firmware coordinate system to the board.
+
+    required:
+      - compatible
+      - memory-region
+
+    additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - mboxes
+  - mediatek,infracfg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6983-scp
+    then:
+      properties:
+        mboxes:
+          minItems: 5
+      required:
+        - clocks
+    else:
+      properties:
+        mboxes:
+          maxItems: 4
+
+additionalProperties: false

-- 
2.56.1



