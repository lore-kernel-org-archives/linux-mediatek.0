Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66387606A333
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 13:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QXCxhARv;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qzOHA0Lz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YA+6z8fwUFALV2BIcWmKIPGaaR+xn4eQw6C56GTK7oY=; b=QXCxhARvv4Bmaz
	b+bWN19CGhb6q/ejgSZiP7MXKlRmuqCRK637MzdLV+Xdf4i/g3TEnQX9ym9nh/bDWB8z5W8HUpUBy
	T6Jo2kI5ScDXcwsQCU5tdPU0s4B81slGErJwX6dGiEyt0aqmBH/q5oDoopeY4risc5zcn7oSgeWbm
	YEPwRZyJinrOnVOf1uHkyESTvwL+iVpNQPh+wUDDE3iOE1VRCVhWDa5mwPVHj5X7/y4v4v74XSRYu
	mmWggN9iv7dsVzD151bpPflC8CrMJKHjNPsKwFnPRfEBBSpxSJZy69cIgZcnP3a96LyHxDSlBhGAi
	b4POVK1fpIttBNA9UsSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6VZ-0000000EfmA-3wpm;
	Thu, 03 Dec 2026 13:05:57 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6VP-0000000EfiP-3537;
	Thu, 03 Dec 2026 13:05:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796303145;
	bh=1gJJ6/uzC2g7F2a5yKsjp1rkWH9VZx6rwBJtSZU2Zu0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qzOHA0LzfvztAhE78/ycWTKAO9Tl2pMpKOYKMu6ng6MQitSXaI9wdrKUY2LeRdg9I
	 foW/5jr6S5G4hMxMRAFSIvbTZG7we/V9yeoZ7e/u2gcWn81LISEfHCwYzEAeyxuTyw
	 tJWCVOcE86YttcYqd9lwAarU/M2VYABdV2TBxt2HQNqSVM2HsVa0kGWtWotkeK/rHB
	 Vse1LYHNOC6D6O7QShQ29A7kINC0QvwKpkU4MgdK+D6hAVwpg0XdiQVqfVGbl67pde
	 P/JH4nG3vnlOhKwc3bDOq+wI+j8eN4x0OfyGmwY0uvKnrVm1F5hq4eC/P67KctR7Aa
	 1pjXWBVXrCD7A==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BDC5E17E0183;
	Thu, 03 Dec 2026 14:05:44 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 03 Dec 2026 14:05:37 +0100
Subject: [PATCH 1/2] arm64: dts: mediatek: mt8196-pinfunc: Add missing PCIe
 functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mt8196-pcie-pinctrl-v1-1-3ad964dca8a3@collabora.com>
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-gpio@vger.kernel.org, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=1gJJ6/uzC2g7F2a5yKsjp1rkWH9VZx6rwBJtSZU2Zu0=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEWknDGjk0XiL8N2+vC684JaNqtaovPbf6j83R
 cKyXYut6eaJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxFpJwAKCRDT67WWa7mR
 lh+KD/9qXfC/dhQ1NeYUhuAnl5TIxVVSGEepnmsqFQ8IENzDCSaPolSrTQIeJf1nTAzNLnGgax7
 NQjoQPxBCNQSsJ90j8yLPtpmT/pZyEW1kQQG9XewxVSs5dffni+DI/fBIyAOXPrONZBfR532k7I
 IvTzUrwIkQMWB5cWDXyyM/sUOeV/L4fD4CmXK2jQ1rojdCQWCv0TnopZpx2UC4RG7xR/vojIJKl
 MUvx4UAzwVy6KlwFq7/qkaERFxmv5XveXrSrhgLNs/NC2L/e9U2jGguuI5wiJNIjVsHeFde5VC5
 gjA55UBInNqtzD8UJCnxsWDC1eHebCUVmFmJwBmupuG7PJ+coo3lnDjHgkOkTLOKKmoqTy9JvS7
 DK3B5z17kx+gIEFhRwnF0FCGginPT2Ws+uoms7RtD/VLlbV99NTHOEKuFqkWxWL1e7MZoPGcTt6
 uAo5sqOwdSBV9/0PdOIYUnPxk0HPZzB+Du9SeLwIMtW2GQ349cQwa9LHEJSnjuvDQkR1N+1Wkwg
 Z93aAJyiL3qZRZv2tO3NuO+Zww+XilRpI41UvFdmYyiVGLUndaV3F4G8XRoHiLYjzpBNoJXApPd
 bxDq6g1O62Qqt+bEbF88Q1Q7TcVXq7MJCU8DsriwIP76tkGgPVOkr2A9F0S76TF0IxXs5W9W7lK
 MvkYxB02i/ujGsA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_050551_142152_3B5D340C 
X-CRM114-Status: UNSURE (   8.85  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GPIOs 169 to 171 can also be used for PCI-Express using function 6.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 arch/arm64/boot/dts/mediatek/mt8196-pinfunc.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/mediatek/mt8196-pinfunc.h b/arch/arm64/boot/dts/mediatek/mt8196-pinfunc.h
index 99535a6d5cbac..b93b512bab010 100644
--- a/arch/arm64/boot/dts/mediatek/mt8196-pinfunc.h
+++ b/arch/arm64/boot/dts/mediatek/mt8196-pinfunc.h
@@ -1060,17 +1060,20 @@
 #define PINMUX_GPIO169__FUNC_GPIO169 (MTK_PIN_NO(169) | 0)
 #define PINMUX_GPIO169__FUNC_SCP_SPI2_CS (MTK_PIN_NO(169) | 1)
 #define PINMUX_GPIO169__FUNC_SPI2_B_CSB (MTK_PIN_NO(169) | 2)
+#define PINMUX_GPIO169__FUNC_PCIE_WAKEN (MTK_PIN_NO(169) | 6)
 #define PINMUX_GPIO169__FUNC_DBG_MON_A27 (MTK_PIN_NO(169) | 7)
 
 #define PINMUX_GPIO170__FUNC_GPIO170 (MTK_PIN_NO(170) | 0)
 #define PINMUX_GPIO170__FUNC_SCP_SPI2_MO (MTK_PIN_NO(170) | 1)
 #define PINMUX_GPIO170__FUNC_SPI2_B_MO (MTK_PIN_NO(170) | 2)
 #define PINMUX_GPIO170__FUNC_SCP_SDA2 (MTK_PIN_NO(170) | 4)
+#define PINMUX_GPIO170__FUNC_PCIE_CLKREQN (MTK_PIN_NO(170) | 6)
 #define PINMUX_GPIO170__FUNC_DBG_MON_A28 (MTK_PIN_NO(170) | 7)
 
 #define PINMUX_GPIO171__FUNC_GPIO171 (MTK_PIN_NO(171) | 0)
 #define PINMUX_GPIO171__FUNC_SCP_SPI2_MI (MTK_PIN_NO(171) | 1)
 #define PINMUX_GPIO171__FUNC_SPI2_B_MI (MTK_PIN_NO(171) | 2)
+#define PINMUX_GPIO171__FUNC_PCIE_PERSTN (MTK_PIN_NO(171) | 6)
 #define PINMUX_GPIO171__FUNC_DBG_MON_A29 (MTK_PIN_NO(171) | 7)
 
 #define PINMUX_GPIO172__FUNC_GPIO172 (MTK_PIN_NO(172) | 0)

-- 
2.53.0


