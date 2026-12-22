Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7847D606A339
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 15:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1i/+duoB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXU5JYK6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=; b=1i/+duoBlE1Qz2
	kvtL0VtHl/DKqlNWbb2J/HjtGUAsnJMNA9GIo1SG8AFskN/hlYvyVAv9+EAcpr81hgtrNtK/0geUM
	/37PFuKiIxlhUb2PELPadH0rgvqqErnCqRoFEg4haQ2bFZr3v8deoUjzYPN99pVJPh1ln20z315Ml
	ICMvRkZzU7Z435YgZ92sBXOoEpfHQjf45CWCoWF9+8HAlJZ8xtyKrqxh8yQC7pLnkhddc9gzDXmta
	3yLfaiWCpl+/JGeW5QDGirjFY8iPOBZ87vF+ccreynxSrwcD7Lb9fBqeVhStla7Tt47uR/gLO5Is4
	8sPlUqaezzeCDY4IlMlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1vf-0000000Ax0M-0iHJ;
	Tue, 22 Dec 2026 15:37:31 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1va-0000000Awx9-1wrO
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 15:37:28 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4f13c94e364so132304f8f.0
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 07:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953844; x=1798558644; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
        b=PXU5JYK6AkQIr8XFFxNjnxIkFf8NBWmJV6OCtlRufw2HW9KNizigRS8oA16nUE3GeH
         c0/tSWMokyuuEUT6K+NQNMBO0mbphqOvEYNAZjx9IpCc51W8Sl8V7z8O/bBI4wS931tq
         RhJFLwsZ+9kdA86jsCwIrGOshFl0sxC0WYmq0y1Rp5utvzhYqJ5swoTLQ/HcQ+8ndNX6
         dB09Ng9h9creahZbU7+NgAn3ztN8OuEveEUc7uPb2+z17I9sUtq2yTOrQz/QRCY7aEKy
         0DD6/uzAGD00wQ3ME+4QjnN+IpKP6sWNEPsnOrMx3UQQcyTsKoByG43A450fUXDNCF/F
         GHkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953844; x=1798558644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
        b=wt/Ip1Q71uiVV0LqM6XqO/AXke3g6yd0aHAQQ45NF88429SAvf6r72j0W7GXkvSwYy
         KRaNcDFf4zSQPGagPqyD+fyYKyat9jOMUzgGfDdK+qzofTP2fD6D0e1sdR8tnmGImSiC
         5KQbd8S/KwKTdBWu5GsDywtWxQC5Yx6svcVnj0LHPqTz38q8ThKiAG0MKQcMla3BCFxR
         KnFmHMe/TtQRyIpLLxhEH/FJh8inti2Hbsnwh8bwPPeoZkZIqSnih9BQZF1zPeMF3ovn
         I6yvLxXrO7mBLeVw5lU5p3Nl9L2sfKVnhE8ZdzzbA52JnEJt4FKs7ykrmz0JzaOF4QJM
         5IQg==
X-Forwarded-Encrypted: i=1; AL+hErHcfxDX83IA1bI86PYS9+HP3qYRdPycqtpQoxpakpfrEsUNffScpkHWxdfVW4UOK5TSpnI9uU1Z83bbsUn3Ow==@lists.infradead.org
X-Gm-Message-State: AB4q+uGdQXON6sJqqkxNI5QXYs37nx7CznkSTYx3tKuVcs55tQgqMH1r
	keNz3yVx+G/W8RznrcXyV3BErrJn/aiDxhxkwDDxLqFYS0FRMlwVXdO/
X-Gm-Gg: AZFdTZfe6bU2128lGwjbVcNBT3R0sDzP7jXsQHrcB2lwp+YJXuaPcSfc3WQ/eZdDl7H
	QOX2jTbQ026Z8TRpcSn7artDMS2DAAzOP7GN+UyHM2QCuxGTQcQbMAgE/KkO2jgcppo12QvodDg
	5Jl7wGQfijYzTHjau1vDFlPQ2lB5EcPsRhEBSSnczIRobEUPf99h7diEbUfhfZRynPgDIBeAi6q
	xj8jvpqdym0fmy/nZih1ZsPuUDbNvZkowUYpLh+SMsIne5z8sXV5E+NcuqbNvtN65W8fxMfHLyY
	8oOGMcKOQkPEOKebWvgwhvUlO0G2VmHRX9Hk5ViWCROIDUCKXs+VfR+MGZ/hSOii7Pa81IRp0tp
	tlmsf9vkLSQWCc68NZGrLcAc6WlCGSI4Uk6s4Tgd70GjzWmxF7bhdJHfmQtfkDswlAxfmrk8Ei4
	KN/MUddp4ZI/g2G3boUNEsaHZBEKUx2xlDSvoXz0nenTtYA4/QJvaQW9YKoQwBOtTNXq0wwTeaZ
	nonF6dy68vKXF3gj64XvS5+EzdBUgleV4l7jMMSER4vhHD8DpCsuw5mgiAMbICZSCO8bApbK2PV
	Z2eMluNRQ2F+EOUen5i8A/Cthj7q/S2hieFehLgmdmnN5Ql+ygFFSpSbLOMNuzJ4cVYqpKcF2oB
	ueVEWVayZ7X9w3AYx8Q3DD4s67jK1gAEsZ2/yJaNcjSs8Ju6+SMCVBlLlYSsnoChx
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr43049115e9.29.1797953844507;
        Tue, 22 Dec 2026 07:37:24 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:23 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Tue, 22 Dec 2026 16:37:08 +0100
Message-ID: <20261222153711.369425-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_073726_517198_136F92F0 
X-CRM114-Status: GOOD (  10.78  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..105ef76efacd 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,18 +67,43 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2:
+    maxItems: 1
+
 required:
   - compatible
   - reg
   - interrupts
   - memory-region
 
+dependentRequired:
+  clocks: [operating-points-v2]
+  operating-points-v2: [clocks]
+
 additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/en7523-clk.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
     #include <dt-bindings/interrupt-controller/irq.h>
+
+    npu_opp_table: opp-table-npu {
+      compatible = "operating-points-v2";
+
+      opp-400000000 {
+        opp-hz = /bits/ 64 <400000000>;
+      };
+
+      opp-600000000 {
+        opp-hz = /bits/ 64 <600000000>;
+      };
+
+      opp-720000000 {
+        opp-hz = /bits/ 64 <720000000>;
+      };
+    };
+
     soc {
       #address-cells = <2>;
       #size-cells = <2>;
@@ -83,6 +111,7 @@ examples:
       npu@1e900000 {
         compatible = "airoha,en7581-npu";
         reg = <0 0x1e900000 0 0x313000>;
+        clocks = <&scuclk EN7523_CLK_NPU>;
         interrupts = <GIC_SPI 125 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SPI 103 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>,
@@ -103,5 +132,6 @@ examples:
         memory-region-names = "firmware", "pkt", "tx-pkt", "tx-bufid", "ba";
         firmware-name = "airoha/en7581_npu_rv32.bin",
                         "airoha/en7581_npu_data.bin";
+        operating-points-v2 = <&npu_opp_table>;
       };
     };
-- 
2.55.0


