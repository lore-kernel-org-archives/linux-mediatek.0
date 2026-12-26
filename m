Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9676F606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 06:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VMntmm9z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xye0Cz/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=; b=VMntmm9zwm0ULR+PXKAd/r4KUl
	ebzRxMSZJ4Sr6HxQn75n2gTMnPcGCizMjnbyQLkDJkKFjiai+LzJLw4T8DWQtGTe6cpRaKCMnMb6p
	Y2pjhttxoqr4f+prbb4y/FT2RTFVhWzJcg1ZxzCSXbUHNBfTZycyjff3KZ1E1lR8Hc9d3Yd+F1pJn
	vyUlBmw/qPdbqEL4KaV/ll5N7ytUa/BoZYyR+IPB6gn4eN9EqiZQNwCBgpU2LVbdILbAzhd0eoGF7
	ar+YvIU7GiUAloR4YvuyWsWAEOUO22bNzzyB9yFeReGdcz5uvsiOHinXfKbQgVtD+dsp/0LEb8lt6
	rkAIqzLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhLf5-0000000H5ST-0MRS;
	Sat, 26 Dec 2026 06:53:51 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhLf2-0000000H5Rm-13jN
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 06:53:50 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3282db206d3so5044232eec.0
        for <linux-mediatek@lists.infradead.org>; Fri, 25 Dec 2026 22:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798268027; x=1798872827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=;
        b=Xye0Cz/zo85JiJ1DbZFYiR1HBxR0EX7NYNRRaFtRO3f8Ng8rDhh7KiJgOJkL/eSDMB
         csa6egpc26qVEBfwol3XIIcfOhnCePY/fmHdXsvlMdoAaFS0PwCJhS0F67uLM6H8umnk
         MEq7wD5uf3I4qGLAvf8Hdcyn6QT+aYrUNaZ7swDt0/VCv0EPWDHRYH8jAMjt6YiBI638
         2y0oqSPfRA8BuEaTjLOf6H+5hNVl1V9g/bI82b1NbSTeoBlz/ljKc2jfa5dmNq9wElR7
         41L39w2V+rlZAsICT2FNdaxh23dH5zdMZ1rgPfEhxxDX73jSpkKvtkkqVw44qnqEbiPt
         aQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798268027; x=1798872827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=;
        b=QQcwnS/7c8DEVcCCNvrt2CNKBR+Tco949iUuhNRyu2C7K1Kao7rGxUXxjWcjQ7YNeo
         YgIefPs8T4Ir5DS1upoCRjDh9CxZXd1JwcE5dfGqXZ7nWqxGb1A3BCNgfFRqHw+NIB8q
         P0MtejMELMO2IrzrffttRekmQbsWqOW7kaAa/6//SPqFT984e7bdYaKE9Mk6BHDFP3uY
         d9VQJcKWWotEBRVLsGM30S1QkQBuZTDCjlPIRDLNEX2NwqXRwNc8rd/RqQr0cRGpLbtW
         tYDMe3+MyGip4QHyPAim8vmV6cNmXJanC4x4XYVh1SFckLTc+3gJK1iP7pgJOWHSXBUx
         iAVQ==
X-Forwarded-Encrypted: i=1; AL+hErGGuZBWm7Tx5sTRyk5xlsPuOHHKlI6VxImGSJwHtEKaVGJSqgYVuVWM00O5/n9Ielf3Si11EMUOuCKm3OTENg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFTgrqpTSm6kOSn1SqKS4VxH3S/c5r+QzlGm4jRlTKDwtAiA7TI
	N9EMt4aLNrtCaF9PHnu4ur8N2DkwLBDFtKV/MH+xSpzWwm2KVOCkCUE/
X-Gm-Gg: AZFdTZfJ/TtmSWO7xYkT/0t1jClclr/QCr3sYp89kAaS9OY7qRYNLoTO2vr2zyR3gZI
	IxtJs8hx5Te17RUB5NjdLsINPv+Thrdkj73FDCdsOp8UmbZzysIsOwYhX/OW5+qUeI+qzzpNoqV
	RFGJWptYtCZP0ZoPszzjP2S29imMKrt3xK1J6Pqxqao2lLR1ycuQE5H2fvAGlei2ApABIsqEpQW
	gEKqgbzsi2f98qIP9dCa7sh2CIJK25E+d1ATVpj9w4CKIXYUA+71OKGvEFQsHqWKWknhG+Nf3Ws
	5PcrPY9r5LSaoZufTvf7Vouo584Gw09nOzNEPsZ00YYpzFZC7QRLMpGS8JcSuaR4BHPqTUkAzwq
	3pERJ45SB0y/xQlfBuX8P4VExna9nrp3x2QI76H8TO5hYjd32nHHBEBetP/OIgnIi0Ml4v9BtJh
	eceTAcMpSm/z4rMoiYVPVrMrDpiZliG7GAGXWr/qzAiapHarBJHPat9cS01aHOqTKeMAID8Ck42
	2YjJXOMx0Vca150yi73OZuvWc6LuSCIhhN/vdtNQwsw4GzQ0cmUobWgm+MruSp4SQxWyvfYdHNb
	VgeO8polapV4oJvkKWAyQSr+Mn45wDw/dT2AJUVnnkEgMPRy3EVtavn0L89sYFd38/mKpo7mZfl
	vQ+U7TpNNtSM=
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr20662933eec.3.1798268026650;
        Fri, 25 Dec 2026 22:53:46 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm21737773eec.27.2026.12.25.22.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:53:46 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: maxime.chevallier@bootlin.com,
	netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	biao.huang@mediatek.com,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next] net: stmmac: mediatek: unwind bulk clocks on RMII clock failure
Date: Sat, 26 Dec 2026 06:53:42 +0000
Message-ID: <20261226065342.379750-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_225348_396615_8C5B0E29 
X-CRM114-Status: UNSURE (   8.67  )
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

mediatek_dwmac_clks_config() enables the bulk clocks before enabling
the optional internal RMII clock. If the latter fails, probe returns
the error directly and the runtime resume path only unwinds stmmac_clk
and pclk. The bulk clocks remain prepared and enabled in either case.

Disable and unprepare the bulk clocks before returning the RMII clock
error.

An AI coding assistant found this during code review. A local x86-64
QEMU kernel harness ran both versions of the callback with four or
five bulk clocks and a mock RMII clock registered with the common
clock framework. After injecting -EIO in RMII prepare or enable, a
successful retry and disable left each bulk clock with an enable
count of one before the fix and zero afterwards.

Build-tested the driver with W=1 on arm64. No MediaTek hardware tests
or kernel selftests were run.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4fe3075fa699 ("stmmac: dwmac-mediatek: re-arrange clock setting")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
index 859ec58730..e926a9c774 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
@@ -636,6 +636,7 @@ static int mediatek_dwmac_clks_config(void *priv, bool enabled)
 		ret = clk_prepare_enable(plat->rmii_internal_clk);
 		if (ret) {
 			dev_err(plat->dev, "failed to enable rmii internal clk, err = %d\n", ret);
+			clk_bulk_disable_unprepare(variant->num_clks, plat->clks);
 			return ret;
 		}
 	} else {
-- 
2.47.3


