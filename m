Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF740606A6A4
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 06:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tub+VV4j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntytq11I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=; b=Tub+VV4j63J1xXZfyYIwIdoNon
	18trrfEyrr7Y5JYm2gtMmSHMt6CIsGbsRfUxgES9xRFCT7dFzWOMejil7urb15qhGsJp0I75UIxgi
	FxEFX94zl9Zx7qVN9cym9K1fgKhohM4kDe3pWXGKh3uNdJiNZ3ZLKJK2n6c7uqRN8gNjn2U5oOhsG
	cJpLc1b/OpoxUdaEuC/opuGSWwWR5fZzLpAUgEtOZcoPGDeZEIaiHwkatQbb92yr5HrTIV9RpsNqD
	AvjaKYs4vEoACUEdm4GELAeQXilgKnDqPg/nesrrDOHUZKe8qcz2S2gsaCYR4Ax404EMBI/Stxaun
	rfDffAKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiy5-0000000ClPK-1kNx;
	Wed, 16 Dec 2026 06:58:29 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiy0-0000000ClMM-02XQ
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 06:58:28 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so10572445e9.0
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 22:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404302; x=1798009102; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=;
        b=ntytq11IddmhbED1SqvL63cch0X3MW/Pj6AHL/xUufH/VtMC96HDwTjJ6Bd4OR7yV2
         bKJIufB/wLBhTJgvPskWJiJC6MnMZFnx013QCuN+BLEl2xijV7EEnhp6iOuhH75zPu8L
         pyyhWHmponnRvzHwRqLULL3SrIOm6u4NSxllA0rUMxbTT9tIGMG024Fm4fe9KreEmyyP
         0jKRdaXgrTRWMH7D2sxgmXf7Eb2Qy/6GoST7ipAw+jvghE3oKYM9N5BFgj4VED0vSrfq
         sQmSMVhBGsEEE7GnUu4yAWbf4xPhp4CgZTPFP5WR4Bvs5EKDF5Xvh3elLfOfPDiigOGV
         8oKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404302; x=1798009102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=;
        b=iqJZ5LyxHBxH3j77qS5+5Ln5cTZa3l6QtzL8pQIDFsRJXZn9p4rbi0i/6VD/vmdTYc
         pA/2l4yuyIYqoO4/X9BPee9GtAJ1rZrgZDJqtQEo66FPk9iE0fcKlUqct06dLmkrZMyw
         NkKM3k0a47t67YwxWc6Q8cl8xVMQk6cqe4MuZ/fi6oXzjyQHaXJ4OnHJurkFKPRBD9px
         UbtyP62s6fOcgX/nQU3waTZa7JDs3XL7CPEr04gTO74Em3TEeTSYAAEzaRwxsmXdGkZv
         qRV3JYd4nhSQ6ABokqzHdbp946C+xcO9DwAathUPpfubSH+pzMhQZJOZqd67lCwerCuF
         +LuQ==
X-Forwarded-Encrypted: i=1; AL+hErEorM8u5tXTPh5A28FXf168cNBt12fVgfdX6W1WnMNddAuHnC46FoOtR+wWi+Tdp7g059RlRUivXbMTCdwrbg==@lists.infradead.org
X-Gm-Message-State: AB4q+uH/IQ/2YxwjTthy91GhQDe7KRm45rDcGarmbjtcyXRtAEXvbMzD
	vUIAXG4WvVRpA1eUtdcNZC0Hu1VshuEaSy/FEXdlnh1kpwCw8ZQMdeMc
X-Gm-Gg: AZFdTZcWsO8auZDBE2G2VveUPQcFYp4kaiNxEkQ3KhT66qO29XlIvIyQbpnNfjimX6S
	7S/adixlhITuy4ugjjHA9+7FXpizzuMdWtMeG42Mzps0Qk6NR4PHPVzlGKP3lMKl6tMiabqmpiV
	bwWjeMBFqNffHp9GNmYiNhojEVPeg6X3pNbLGAGEEqe47Wauaj/zbp9GP+uLSEI6E2byIxqS0GD
	rFdKOu/kb7p1rw68ad7CGgTPboSgTyNeTrre1x9/m8TtRZ1gq4yUv/YkgdXBgyz78ZeEeQzxCUy
	p3CS6/lKLaybOgf2EuC2EJqoDN9PAcFS3QdTwxTHjNrwRg7rg/v3sLRD/ksadXbUsKi4pDcSDER
	pc5AbTHOU1uOGFzuDEMpi8QsinScPN6CTn9o9EsiYu22N8vIXBda8eb6bQ+FSWPTDrupHbX1VI4
	FUbFZqcC2E6/Dn6hfAeLXkzfaLqTT72gpX/bdIK7rWF43O/3cBbKhYpOIDNVeU0ZUttpsHEIgrX
	HAnrs7ten6hZAz4DBxj7BQYmGEG/i3aC/9LvcJSc2e6KCZ/FGbV79jo34yx7p3BOlJLQqChry7I
	No9+NGuz6AfxmUZWmmw2ULajIxth5C1xD4rcolxSTqSjrE7yFnEWrBdX4neGS1BNi9mSHaW0/Rr
	VOVXgrAEwVgnS0YclBAy3rDzEVUsYOMMBoCQmHEerts6BLC4h+IlIpRs=
X-Received: by 2002:a05:600c:3f08:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bd936d7fb8mr23353085e9.35.1797404302073;
        Tue, 15 Dec 2026 22:58:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:21 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v8 0/7] net: phy: mediatek: calibration for AN7581/3
Date: Wed, 16 Dec 2026 07:58:04 +0100
Message-ID: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_225825_296659_F5BCEEBA 
X-CRM114-Status: GOOD (  18.04  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This small series adds calibration support for Airoha AN7581 and
AN7583 integrated PHYs.

The calibration logic is quite big so I decided to split
the driver from the mediatek one to keep things organized.

Minor change were needed and just additional symbol to use what
is common between mediatek and airoha PHYs.

I followed the naming pattern of mtk by calling the new source
airoha-ge-soc and related config.

The calibration use lots of static table and software calibration
at runtime instead of using efuse to calibrate.

There is one pecularity where some register and calibration needs
to be done on port0 first and then with the related port.

This is O.K. as port0 presence is mandatory for the functionality
of the integrated switch and it's assumed to be always present
on the MDIO bus.

MAINTAINERS is updated to reflect the changed code.

(this was tested from a long time and also verified by Airoha for
correct order of calibration)

Changes v8:
- Fix kdoc warning
- Make the calib table const
- Reduce too long lines

Changes v7:
- Readd missing patch for __mtk_tr_write
- Better handle EEE
- Better handle master-slave config
- Better handle locking on trasformer selection

Changes v6:
- Fix deadlock with phy_package
- Lock the bus when using the MMD package OPs
- Better clear and handle cross PHY register
- Fix non negative offset in calib table
- Add imply for Airoha SoC DSA driver
- Fix wrong documentation description for function

Changes v5:
- Add review tag
- Add additional helper for phy package
- Use __phy_package helper instead of phydev_p0
- Better use lock and unlock for phy package
- Configure base address for the phy package

Changes v4:
- Fix typo in Kconfig
- Prevent out-of-bounds for zcal_ctrl
- Protect concurrent rext_sw_calib_done
- Validate port 0 presence for calibration
- Correctly set shared local variable
- Use phy_package_init_once for shared tables
- Better handle early exit restore
- Better handle phy_select_page

Changes v3:
- Address comments from sashiko bot
- Apply review and suggested changes from Airoha
- Rebase on top of net-next

Changes v2:
- Split header register patch from cal_cycle part
- Fix missing EXPORT_SYMBOL_GPL

Christian Marangi (7):
  net: phy: mediatek: export __mtk_tr_write
  net: phy: mediatek: move MTK GE SoC registers define to dedicated
    header
  net: phy: add additional helper for PHY package
  net: phy: mediatek: split Airoha code to dedicated source
  net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
  net: phy: mediatek: add calibration logic for AN7581
  net: phy: mediatek: add calibration logic for AN7583

 MAINTAINERS                              |    9 +
 drivers/net/dsa/Kconfig                  |    1 +
 drivers/net/phy/mediatek/Kconfig         |   23 +-
 drivers/net/phy/mediatek/Makefile        |    1 +
 drivers/net/phy/mediatek/airoha-ge-soc.c | 2065 ++++++++++++++++++++++
 drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
 drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
 drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
 drivers/net/phy/mediatek/mtk.h           |   16 +
 drivers/net/phy/phy_package.c            |   61 +
 drivers/net/phy/phylib.h                 |   82 +
 11 files changed, 2701 insertions(+), 531 deletions(-)
 create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
 create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h

-- 
2.55.0


