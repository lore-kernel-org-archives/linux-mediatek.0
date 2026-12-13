Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A4E606A32C
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 15:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N2JOzbuE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5OkbrvP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IenW/YhWMPEsOV1zeizqlks/Zm7unGu0TYVjtKiiLEE=; b=N2JOzbuEfvQVpyVDpoUIHwfqOd
	FOC19tKqd7k/lMvVyzLXZs+3C1nSQR9/Ij8yZT1x/rWJGQgE81HXosMC232+daJ9jb4fiw5sbdxd0
	XnmFbSrDx1NMQZVns/rqxUoa1hkcKyE5a2aMyH9PLFzDWJaoBEMoA11PrI78KbdfWipZNu37hHH8d
	bt2pJDUrrx61barW/eGpn3XHIOIdmTxWHUNofemnuM8mrJwu2sI9AYkkt475TXPRWu/uDmobAvFA9
	XSmOqyqtvZ6diSOlhacFYCmOKypT6oKYt6idh2zHF4CisLlzTLrsLzLbo+0GOLGLM+clzdRx+4iQA
	lLudveGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclTB-00000005DV4-426v;
	Sun, 13 Dec 2026 15:26:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclT1-00000005DMH-3CYv;
	Sun, 13 Dec 2026 15:26:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB19D618C7;
	Sun, 13 Dec 2026 15:26:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797175586;
	b=VMzR1cTO0h0i1uSmd0X/5GhR1AEv+er1hX91PfQjYs596pn/p8zzwJmgAB98fNbxyHEB
	 xwkbdhApN3mcO+R6ZVWJYAQosRKKrZt/CIDGEuAznRgvVZbxSxsgBSaNgk7fWR011x5xl
	 hQs+ao6aDuZqml9nuDpYCzPnwgFANuRBSS+HU0ucoCGyL4g96nJfzVcEQ4Dr/o7MgSpYa
	 h3Xzi3HQ9kevxcGdc+VIosNbh6DKI54vkol2Zbgqf3UObTiClCcHQCw7eiU19TEILax0A
	 6cq38Fz3s3y2rdh4Hc7d3bdERTEb0SsTkiV1HWHSe4T70c06ITJtPOgwTOKiLGKuXCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175586;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IenW/YhWMPEsOV1zeizqlks/Zm7unGu0TYVjtKiiLEE=;
	b=RMh7yF8Purs/UQu6oU1aws8qt/MHQC1wPVjU6Q4Gs6TDWVARVWqL46yy3F91EIko0I8X
	 Rjz0AKAEJ6ocb6Te8u5BC+O58pPNjm5HSLQgntAgMq84lFUZy9AnJg/FfJM38rfkDgmta
	 ncng4CRp52eItOIvaqIZvdagCQW7nUvxLc/MW6COocHJThjW4FrTrIcHp40X/4emsn8w5
	 UwYTnrvOWZnDDyTSVvYVM49YPs7ntJ1iuV1PcU62M4bcxYgSCoOUPVqe85zvUXBShTGW1
	 GBBjM9IlzKocPVDZcPWynfB0cQw7sdnsUbpLwrK3EBY8EyEujcdF+WrGaXmwg0CX0gQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F15491F01566;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175586;
	bh=IenW/YhWMPEsOV1zeizqlks/Zm7unGu0TYVjtKiiLEE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C5OkbrvPTxqWgnR+axOZYAF2Rm0/VCwWfhzRURvKLAVfA1YtjNvQKSPxx58f35W+K
	 Fc4uPRbwcUHBxbeveYEL/2LCsxCwHdjSx3+k8iPYgn4YPhEEqlXDtvqtS25oXpxn9v
	 bmqDNCnz1UJuZPAMG0fifJwsynIRJsKP2cgcmBA36zf1bsXT4ITrGboWbQpI8IK8so
	 dVJ/qQryhmRw2NbK3CgmC1YKfzOUV4LQtTtE2P0MarYRU15oCPNk3/yXMAptSLveYz
	 JcEB0G7SIntCP1W0F+xkFeZ798SlP3ylCljJUhOdXsNSbwAW0OOA8FQYygXIfXQyIC
	 Fe0zwswHUZ12Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75AA35354F;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Sun, 13 Dec 2026 15:26:13 +0000
Subject: [PATCH 5/5] arm64: dts: mediatek: mt6797: Switch to the new power
 domain binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-mt6797-power-domains-v1-5-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
In-Reply-To: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 linux-pm@vger.kernel.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797175583; l=4080;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=xNndn/x6E37PxQTq+1gBzxRpWTCPhoXQQ834T4F6xa0=;
 b=D7edZHKk0Ln6YHlNAgrA+ux9SpQEtNg/S829GcJY1300bb8Cl9SDBvtoWD+g7cTicu9xlEiuj
 eFck0porSOqClDYM8LM34YawEZ7eR4bG8W8rlKbFTStJ/5yvKYy/1j2
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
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
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Grisdale <bengris32@protonmail.ch>

Describe SCPSYS as a syscon with the SPM power controller as a child
node, so that the power domains are handled by the new mtk-pm-domains
driver. MM is the parent of the VDEC, VENC, ISP and MJC domains, as in
the legacy driver, and MFG_ASYNC is the parent of MFG, which is in turn
the parent of the four MFG cores.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 arch/arm64/boot/dts/mediatek/mt6797.dtsi | 99 +++++++++++++++++++++++++++++---
 1 file changed, 91 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/mediatek/mt6797.dtsi b/arch/arm64/boot/dts/mediatek/mt6797.dtsi
index 28fbd4654a80..142c520d955a 100644
--- a/arch/arm64/boot/dts/mediatek/mt6797.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt6797.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/pinctrl/mt6797-pinfunc.h>
+#include <dt-bindings/power/mt6797-power.h>
 
 / {
 	compatible = "mediatek,mt6797";
@@ -206,15 +207,97 @@ pins-bus {
 		};
 	};
 
-	scpsys: power-controller@10006000 {
-		compatible = "mediatek,mt6797-scpsys";
-		#power-domain-cells = <1>;
+	scpsys: syscon@10006000 {
+		compatible = "mediatek,mt6797-scpsys", "syscon", "simple-mfd";
 		reg = <0 0x10006000 0 0x1000>;
-		clocks = <&topckgen CLK_TOP_MUX_MFG>,
-			 <&topckgen CLK_TOP_MUX_MM>,
-			 <&topckgen CLK_TOP_MUX_VDEC>;
-		clock-names = "mfg", "mm", "vdec";
-		infracfg = <&infrasys>;
+
+		/* System Power Manager */
+		spm: power-controller {
+			compatible = "mediatek,mt6797-power-controller";
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#power-domain-cells = <1>;
+			access-controllers = <&infrasys>;
+
+			/* power domains of the SoC */
+			power-domain@MT6797_POWER_DOMAIN_MM {
+				reg = <MT6797_POWER_DOMAIN_MM>;
+				clocks = <&topckgen CLK_TOP_MUX_MM>;
+				clock-names = "mm";
+				#address-cells = <1>;
+				#size-cells = <0>;
+				#power-domain-cells = <1>;
+
+				power-domain@MT6797_POWER_DOMAIN_VDEC {
+					reg = <MT6797_POWER_DOMAIN_VDEC>;
+					clocks = <&topckgen CLK_TOP_MUX_VDEC>;
+					clock-names = "vdec";
+					#power-domain-cells = <0>;
+				};
+
+				power-domain@MT6797_POWER_DOMAIN_VENC {
+					reg = <MT6797_POWER_DOMAIN_VENC>;
+					clocks = <&topckgen CLK_TOP_MUX_VENC>;
+					clock-names = "venc";
+					#power-domain-cells = <0>;
+				};
+
+				power-domain@MT6797_POWER_DOMAIN_ISP {
+					reg = <MT6797_POWER_DOMAIN_ISP>;
+					#power-domain-cells = <0>;
+				};
+
+				power-domain@MT6797_POWER_DOMAIN_MJC {
+					reg = <MT6797_POWER_DOMAIN_MJC>;
+					clocks = <&topckgen CLK_TOP_MUX_MJC>;
+					clock-names = "mjc";
+					#power-domain-cells = <0>;
+				};
+			};
+
+			power-domain@MT6797_POWER_DOMAIN_AUDIO {
+				reg = <MT6797_POWER_DOMAIN_AUDIO>;
+				clocks = <&infrasys CLK_INFRA_AUDIO_26M>;
+				clock-names = "audio";
+				#power-domain-cells = <0>;
+			};
+
+			power-domain@MT6797_POWER_DOMAIN_MFG_ASYNC {
+				reg = <MT6797_POWER_DOMAIN_MFG_ASYNC>;
+				clocks = <&topckgen CLK_TOP_MUX_MFG_52M>;
+				clock-names = "mfg";
+				#address-cells = <1>;
+				#size-cells = <0>;
+				#power-domain-cells = <1>;
+
+				mfg: power-domain@MT6797_POWER_DOMAIN_MFG {
+					reg = <MT6797_POWER_DOMAIN_MFG>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+					#power-domain-cells = <1>;
+
+					power-domain@MT6797_POWER_DOMAIN_MFG_CORE0 {
+						reg = <MT6797_POWER_DOMAIN_MFG_CORE0>;
+						#power-domain-cells = <0>;
+					};
+
+					power-domain@MT6797_POWER_DOMAIN_MFG_CORE1 {
+						reg = <MT6797_POWER_DOMAIN_MFG_CORE1>;
+						#power-domain-cells = <0>;
+					};
+
+					power-domain@MT6797_POWER_DOMAIN_MFG_CORE2 {
+						reg = <MT6797_POWER_DOMAIN_MFG_CORE2>;
+						#power-domain-cells = <0>;
+					};
+
+					power-domain@MT6797_POWER_DOMAIN_MFG_CORE3 {
+						reg = <MT6797_POWER_DOMAIN_MFG_CORE3>;
+						#power-domain-cells = <0>;
+					};
+				};
+			};
+		};
 	};
 
 	watchdog: watchdog@10007000 {

-- 
2.56.0



