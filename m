Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2203160A260F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U+om0fdJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Jl3F5Ta/FEPHclAYutwpiYJRv8hESFFphZ+wqOk5Jxg=; b=U+om0fdJcqJq+VWKGvP89OjpKa
	WyeMkLU8IK51+PNQoiZuhc58VnA9gNNmpEPryMF4faUoCcMbEwvEffC7dZuqdNGLrr0A1vFLIR9H4
	jXI8ooHtAo2MmBPXKzpNfI992mwrNzDBxf9L4wCMmg1inmMOrm/BHggk43OwVy1bdlpUGiRTeHT3E
	rLi5b727VG8Ogge3W6kUKorWyHNlDbAogTqOEgXuw7rmf3itQVjP68M0Ip5sPtFgJFqcZ8DcVkbjf
	Z1QljpMQM/AQrnrm3tFcF9I/t+kaH4oZkOmpXcuS9YiUFGZY9y53JDT11UyTzuY0r6sJdkKUxprCk
	qzCsKYRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPvt-00000000eIV-37u8;
	Thu, 31 Dec 2026 23:51:45 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPvq-00000000eGL-2mLQ;
	Thu, 31 Dec 2026 23:51:44 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 710862005C;
	Thu, 31 Dec 2026 23:51:40 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Roman Vivchar <rva333@protonmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 0/2] arm64: mediatek: Add the MT6769-based Volla Phone 22
Date: Fri,  1 Jan 2027 01:51:26 +0200
Message-ID: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155142_850080_478C1C6D 
X-CRM114-Status: GOOD (  11.57  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Maintainers,

Please consider these two patches for the Volla Phone 22 (Mimameid). The
board uses an MT6769Z. Its device tree identifies the SoC as MT6769,
retains the MT6768 fallback and includes mt6768.dtsi directly.

The board enables UART0 and reserves 384 KiB for Arm Trusted Firmware.
It requires a bootloader that passes the RAM size and fixed firmware
reservations to Linux. The U-Boot revision in [1] imports these from
the stock bootloader (LK) and preserves no-map. Older builds that
supply only the RAM size can leave firmware memory available for
allocation.

Entering the PSCI CPU sleep state on the stock firmware stalls the
system, so the board disables that state and retains architectural
idle.

This work depends on Roman Vivchar's initial MT6768 series [2]. The
test base includes patches 1, 2, 4, 5, 7 and 8 from that series. The
two watchdog patches are already in linux-next.

The board binding also depends on the Volla and Gigaset vendor prefixes
introduced in patches 1 and 2 of the MT6763 series [3].

I tested the device tree on the Volla Phone 22 using an earlier build
of my staging tree [4]. That tree also supports storage, display and
input.

The board DTB built with W=1 on next-20261229 with the prerequisites
above and passed schema validation.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/20261126-6768-init-v1-0-abc364a2447e@protonmail.com/
[3] https://lore.kernel.org/r/20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi/
[4] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Erik Inkinen (2):
  dt-bindings: arm: mediatek: Add Volla Phone 22
  arm64: dts: mediatek: Add Volla Phone 22

 .../devicetree/bindings/arm/mediatek.yaml     |  5 +++
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../dts/mediatek/mt6769-volla-mimameid.dts    | 43 +++++++++++++++++++
 3 files changed, 49 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
prerequisite-patch-id: e20e502c77977f3c60685053fa604d10b64ddde0
prerequisite-patch-id: 5c5f77adbf428ab1d7f7d3ed4c6b37aadff03562
prerequisite-patch-id: 44d29701f22b496468d8b1636f0f2efc0e0d8f7a
prerequisite-patch-id: 08c65fc36638f4438bdef33704e9c72c249c7507
prerequisite-patch-id: 52f42e0848d4c571a3d79b3d516b9f18af43cbce
prerequisite-patch-id: 66b7464c0a3cfbbc46fccaec91bf68064ade63fd
prerequisite-patch-id: 975968282e7d8b257cbe7f6f784dc0659615e7ef
prerequisite-patch-id: 9fd43d58c30b780794f419ffe156485d90bfc651

