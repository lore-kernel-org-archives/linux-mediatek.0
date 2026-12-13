Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03273606A6B3
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 15:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=maXPzyR4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCjwiclS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8KCNmWJUaQKRhDqN9gKlWaeRCpV4hwwPwKBhV8NJXCE=; b=maXPzyR4mD+HODZpXLOQB1XVlh
	FqqvoPg7ifb2e6U+jHWXFS677uc1yMiXbdool35B4s7s/Y0UGx5RpQxXhoKxklv5P8cdzx65ny5RJ
	UC0bGF63T4T2WJkdXX5eAa2fApBG5dwv/Dpy4rNFG/zSJ+ER2lobR0zArGECQ68ZF+yIS1trIWGkO
	jJ0zsWPXC2LH+Sj24DfbaQl3z7heFb6JPlPbAYyktBpMpVkXGX/xKHLsnVm/HyYTaAn+3U7cLFT+q
	sEcnZF2yoPNX+UmrjQTkho1Z8SPFpqd+yRVF4w7vTrJePuY/DGpgeVmX5NGUqK7dfglBZJ/hUQxwA
	wA7ge/LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclT2-00000005DMj-0COB;
	Sun, 13 Dec 2026 15:26:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclT0-00000005DLz-12Zi;
	Sun, 13 Dec 2026 15:26:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 85EAD40262;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797175585;
	b=mml2c70o0jcQ6DvplGMVxd0RIpyjwvmkXBUIm8ksXPYPSvL2Bd6c+C0a7J9erpRpe6JS
	 LR+K5Wdyty8J+52SLUsLkauhzlGD0m+0lOXS2mVRm67zFXm2hUeRK/wNWHxoncb9tT935
	 ZTW7PgZvDqvTr9JMJ3MU/D/ScPqgV3fuBaen0HR79QqozxPtqgarePuSlk4eNWwZwY/CJ
	 yHdN1bBNMOdUimUT8RROvM9BpkCjzl86HoNsXRtwipp+I8KQbyVs1JdWbOnDlAvi3P5I2
	 0e5Tzm3aNOS+09BJbQPO5Kdx9qCLA9Ke4ggJmbF7wKLxNa75SRE2Inrrg3TGASNzxOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175585;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8KCNmWJUaQKRhDqN9gKlWaeRCpV4hwwPwKBhV8NJXCE=;
	b=ondMNArbR2BoTMyWJsIZX644bACYqSndGm6e4mMguunfq6BD98hCuohOJ7Ac3pZIsI4X
	 7ZJOwYcfuIq1jjgahmJCHYrRDmdohbUl8kHv7PO7vzfhiUdW0LpK9TT3tVSxTavLlCoJh
	 BHI5LyK2ryAFHSsuXqJnoFYSN6lBTf/WkQcXouF6VJiFaLEK0qBfpr6Gbn3Xx2bfedjxT
	 zLpj1sdgaOc2xjwjkcJlYQ0//6Tsed308CAVzfeXJk5O5GTRrJBvJpm+x17ETIvyuv5G3
	 sIa2tQWNvlV1htSFlRwF5y2i1Ozyp9uDgtg4JBUVLCgnjz7zminbWW013k6IKnW2dcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D572A1F00936;
	Sun, 13 Dec 2026 15:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175585;
	bh=8KCNmWJUaQKRhDqN9gKlWaeRCpV4hwwPwKBhV8NJXCE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jCjwiclSlZv6XRC03UYMDS4+zgACYfM3Bcbm4+EFWnMKfzl4dxWTuX8VEQ6cwcczM
	 pCez/9QW5xS43oNyLTIZ6vFBlqCp3nlP5kKwRfg4y+DxZj9NOL5ttpcWKr+P/iX6KM
	 L83tGaJ9L2HIKofxSV69nPYNoufDbkuJygeSh5WUuh/s2JxcN6Rkflcob0Z742G7qF
	 y/JFmO7fcFP1r9XRZdnRKWkydfwPdxAasIDznEbZZU8T80K4MEhNyB6K44YSrsH7es
	 fHw6y6lVXkKHq6GZLMbi1hmzpAeTMi8WQsiaOY+7gCdfsK4JQMie4yXg1esAP+QnVQ
	 7N5khtKBxbtWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 342D45353F;
	Sun, 13 Dec 2026 15:26:24 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Subject: [PATCH 0/5] pmdomain: mediatek: Move MT6797 to the new power
 domains driver
Date: Sun, 13 Dec 2026 15:26:08 +0000
Message-Id: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywrCMBBG4Vcps3bAjCWlvoq4iOlfHaFJydQLl
 L67UZff4pyVDEVhdGxWKniqaU4VbtdQvIV0BetQTbIX78QJT4vv+o7n/ELhIU9BkzHGKAit79u
 Dp5rOBaO+f9vT+W97XO6Iy/dF2/YBT0UjyXgAAAA=
X-Change-ID: 20261212-mt6797-power-domains-efc2ea469436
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797175583; l=1839;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=t/h98J5PnPX0oeh8AMOwLFRi0KyzmAaSWJEDkRVNVxk=;
 b=Ejrka9D2YETrvC1+xQ6GKL1WxQo0SAj8v7mfefkcA4/iBqKxKv/3yB5XRHFcAh+a5Zbfk+iRj
 aa+9tfgfTJoCzIOYlwdP8Ny03OGTaebL/fQR++hO9zY79JUg5TToqwq
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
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

This series moves MT6797 from the legacy mtk-scpsys driver to the
mtk-pm-domains driver, and adds the MFG and MFG_COREx power domains,
which the legacy mtk-scpsys driver did not support on this SoC.

Existing device trees will keep working as the mtk-scpsys driver
still matches the mediatek,mt6797-scpsys compatible with the older
single node definition. The binding now only documents the new syscon
and power-controller definitions, as was previously done for MT8173.

The MFG domains are kept off by default for now, as they need the
VGPU and GPU SRAM supplies, which will be added in a later series
together with their regulators.

This series has been tested on a 96boards Helio X20 development board.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
Ben Grisdale (5):
      dt-bindings: power: Add MediaTek MT6797 power domain controller
      dt-bindings: mfd: mediatek,mt8195-scpsys: Add mediatek,mt6797-scpsys
      pmdomain: mediatek: Support separate SRAM control registers
      pmdomain: mediatek: Add support for MT6797
      arm64: dts: mediatek: mt6797: Switch to the new power domain binding

 .../bindings/mfd/mediatek,mt8195-scpsys.yaml       |   1 +
 .../bindings/power/mediatek,mt2701-scpsys.yaml     |  17 ---
 .../bindings/power/mediatek,power-controller.yaml  |   1 +
 arch/arm64/boot/dts/mediatek/mt6797.dtsi           |  99 +++++++++++-
 drivers/pmdomain/mediatek/mt6797-pm-domains.h      | 170 +++++++++++++++++++++
 drivers/pmdomain/mediatek/mtk-pm-domains.c         |  21 ++-
 drivers/pmdomain/mediatek/mtk-pm-domains.h         |   6 +
 7 files changed, 284 insertions(+), 31 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261212-mt6797-power-domains-efc2ea469436

Best regards,
--  
Ben Grisdale <bengris32@protonmail.ch>



