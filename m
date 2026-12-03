Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F05606A32D
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 13:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYBCXmhg;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YDCHKcS6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YYyl3VRgcjPo3QWicC4efWFbgkbp90vN+OucOR1OX7U=; b=sYBCXmhgIoIR68lLaRCoXcmTZS
	p88KuD/e0XiehtVrKlJNQ/y8Tv/3pTKD9a20pxRGjXkkokiIIcQnxBg/S/V3GJXlO7pNu+6Rvl++X
	/5Gh1GoGEGCZsTHplJJ/xi9FqjitO1vW1OAXC0iWKb8XuGqsUTQrIy/JBKuTmgmVKXYBVKutqKZv5
	7g4fBJyjrb7WTLgxTXzJR2td7k2IdIaQ/yJDqUrJcUL5YIICp6fIIgSnpLCPQLnpfCjE0MDoG64iL
	ihjsQ+J6CYg2mbxQ4u5ovoWK4dauSdVJQLiSYijOyZLtz7ardAAahs/NRiaDo7J/qx/ILfCsjWCVp
	m2gQ73sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6VZ-0000000Efm4-3dq1;
	Thu, 03 Dec 2026 13:05:57 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6VP-0000000Efhw-0aCy;
	Thu, 03 Dec 2026 13:05:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796303144;
	bh=FVOik+cAg4qi9kOumwpnIsuHxwJtE5SK1ka+TMsnxGY=;
	h=From:Subject:Date:To:Cc:From;
	b=YDCHKcS64EsYevRvekftTnsE2zelduO1Xuzwp1WmE67JL8SJYBz2ShSkdksbLgeYT
	 jY5doBsCKHp+7mxp0gVrJucns0IKn4nHUXOIgh1n0pNOwtPyOonFEuTy8ePQqQqEl4
	 k19CKZKz+lm6lFpTO26TgAQQr1G57FNu5eDdRC8QaGkKSlNl0CJR23/iXmRZ7hcLc+
	 EmqoBTJjYS4C+FiP6J4swgwos3usXZ3QkSwAmlizOdc0WSuHVlCm8rALX79NFq/tgT
	 Qt6a6v+OHGFAJTzQ5u1Z8lYYaDmh7c8LmET4PwA+XphXznZuhgBxQ7Qkv1q/v4i2P4
	 fo7bHajvpg5Og==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B785417E0048;
	Thu, 03 Dec 2026 14:05:43 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH 0/2] pinctrl: mediatek: support PCIe on MT8196 pins 169-171
Date: Thu, 03 Dec 2026 14:05:36 +0100
Message-Id: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDtgIvh3ldKFTiY60saQRBHEu
 zety2/x3gmRg3CEvjgh8C5RVpehHgXQPLiJUUw26FLXSpcVflKruho9CaMXRym8cRitNp2tSDU
 GcukDWzn+1+frdtzGhSn9VnBdX2AOKF13AAAA
X-Change-ID: 20261203-mt8196-pcie-pinctrl-abf2d9f3c17d
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-gpio@vger.kernel.org, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=715;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=FVOik+cAg4qi9kOumwpnIsuHxwJtE5SK1ka+TMsnxGY=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEWkncjOdD782R407yGF5GzY4NmKeeoF2UlRe6
 MuKVk2tkE6JAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxFpJwAKCRDT67WWa7mR
 lqr5D/0fft6XHftsQHPNr5M6RVA0ZJiAivO4PawiKO4QxHYKJuYFlqxt5draE0sx7rHhESBssV3
 SKBL+iN9nlrJX/6pxg3XlbxqByGy2KYiaBEBzg3rnK7no4Zg0xaNTEWKDpR7aemJS4sNb15+TdK
 5b5L0BM8PgA0eRC4UYB4RAJp/1sru2AsPCocAeTzG/QGb4pFznOrFQemEwZJwvSRHS0lWHoAFK3
 Tw1TZg+VFQvw8sqxNIccIRRTgK6BAGfKh7FHCk5cqp0ex/XND/4nU/yfDYJocRto+jP/W4AsOQq
 6kGrhG8Cdts13s0RkYou7/oGneQor8kLYYoHgDxUSgIRYjQH0l3ajFgu9SrKbNL3THTnM4z7CMH
 6zzf2tSwWLqw+csS3+uRxsTjVDyCOJTj6xbamDDsTsFVJ0tlF7rYLBTtivYTan84jvz5o5loI5o
 Ksh2QvMer6wGEjakyII23FrDXPonIQKy9MA+uzaarxTSa4IoixpH5+c1eRpyyRLAjOrCepcQN2k
 fp6B3McBT1jiloWFSUPwHwZaUIEjlyHlcvRWwzwLTxe2KAlH+5InC6DK2JF26nxBjSSqpD4vjNx
 U0t5FXJ421q/O5E86XMklU14x1uMUalcpbRiO7CyKqtDEtub+4fvmpd+Mf/pMiG9bzlbcB/2Sm9
 xx6Ev61ev+AKxmA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_050551_120545_1B4C168D 
X-CRM114-Status: UNSURE (   7.75  )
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

Pins 169 to 171 can be used for PCIe port 0 when selecting alternate
mode 6, support this configuration as used on the Genio Pro 5100 EVK.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Arnaud Ferraris (2):
      arm64: dts: mediatek: mt8196-pinfunc: Add missing PCIe functions
      pinctrl: mediatek: mt8196: support PCIe functions for pins 169-171

 arch/arm64/boot/dts/mediatek/mt8196-pinfunc.h | 3 +++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h | 3 +++
 2 files changed, 6 insertions(+)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261203-mt8196-pcie-pinctrl-abf2d9f3c17d

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>


