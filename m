Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94661606A699
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 10:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jE/4U+cZ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TzOMC4N6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qOeHOghiLGFHtxuWtO7u6V6LtqlncN+A7eol7f9viAY=; b=jE/4U+cZY/HeGHd2rw3Z2lM2eK
	WgT70wAS1sBL/YOXwOopo4Us53oixhVPAU67a7B35FEc7nIuey8G1ZAWvYUDTLga5PgAjoIy13kwg
	N17UbnhchH1Z3FY614iH3iK04Jo8p4Cghig2HubBkhzTA62SkVZ6RBwbd9MGjIoOrpkMhZG5Ukysc
	W/t2zpB2OxRExtUY05yteVsTsiEVMSnLoZ4qVEelb8Fj72CgHpK65u9BseZA37u5X5Nr4ZuEIX5E0
	a2b5hTJaevOKUZz0NbruK712e3pm9+g7YXnQivzFr3zbJMStLlr/v/G1KSrW9xb4c0j4rQb6JyDAd
	l5uwpxjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb96-0000000EWTt-0OVF;
	Thu, 10 Dec 2026 10:13:04 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb93-0000000EWSt-3vVS;
	Thu, 10 Dec 2026 10:13:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897580;
	bh=6zVZIQHorAx5FRSRnyFmldJxbXKyr6x8/5vYYrEjdY0=;
	h=From:To:Cc:Subject:Date:From;
	b=TzOMC4N6P8aGHYDYY4Zo4jC5b1A2vqqQLSQcwn8GynbIzecG6ditg3dLS7/d0So3R
	 uGr4B3bkl8e2ryPFlc4vi0raC8bh3qXfeF02gRrzTNcJPfMvONFAdvWVneZWiRHTmY
	 OTDvoH50KuaexLdo9FIpkVsrtp73CiXVoJImATfk3EASCjECP7z+uHTZyHUrI777uS
	 0e1TLUgA5vXvVT9fA24XuijEJoJ3VDukIFuRWM6P0LrO2fGLX1t5tp64vzY4FOrEyC
	 FwR5aMUDsGDc6EufKKtj7g8Qz7auMi1AqrK0H88kiDE8mKxyIU0urC1FsAVdJkENtL
	 tdunW21H5QyCg==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 95A5117E0B59;
	Thu, 10 Dec 2026 11:12:59 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: lgirdwood@gmail.com
Cc: broonie@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH v13 0/2] Add support for MediaTek MT6373 SPMI PMIC regulators
Date: Thu, 10 Dec 2026 11:12:17 +0100
Message-ID: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_021302_132246_DFE7B70A 
X-CRM114-Status: GOOD (  14.69  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v13:
 - Fixed minor typos in various descriptions in the binding
 - Added vrf18-aif, vrfio18-aif to vs1-ldo1-supply description text
 - Migrated to use the (finally) newly introduced SPMI subdev helpers
 - Fixed the commit description to indicate the correct number of LDOs
 - Reworked the VMCH EINT regulator handling to avoid race conditions
   during enablement or disablement and to handle pulldown/pullup
 - Added locking for operations requiring unlocking/relocking with an
   unlock key
 - Fixed error path for mt6373_irq_remove devm action, as it would
   previously call irq_dispose_mapping() twice
 - Rewritten overcurrent interrupt handling to use the API provided
   regulator_irq_helper with REGULATOR_OVER_CURRENT, which allowed to
   also remove the custom interrupt handling and delayed_work (which
   needed fixes anyway, but then now the helper resolved that in a
   nifty and simple way)
 - Fixed regmap_bulk_write() call to explicitly use the number of 
   registers to write to instead of a sizeof(buf).

This adds support for the regulators found in the MediaTek MT6373
SPMI PMIC, used in board designs featuring the MediaTek MT8196
Chromebook platform, MT6991 Dimensity 9400 Smartphone platforms,
and the MT8894 Genio Pro 5100 AIoT platforms.

This series was split from the previous one that was sent (way too
many) months ago as

[PATCH PARTIAL-RESEND v12 0/5] Add support MT6316/6363/MT6373 PMICs regulators and MFD
https://lore.kernel.org/all/20260511101355.122478-1-angelogioacchino.delregno@collabora.com/

...and hence getting versioned as "v13".

For the history between v1 and v12, please look at the cover letter
of the previous submission, which included both the MFD driver and
the regulator driver for MT6373 regulators.


AngeloGioacchino Del Regno (2):
  regulator: dt-bindings: Document MediaTek MT6373 PMIC Regulators
  regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators

 .../regulator/mediatek,mt6373-regulator.yaml  | 137 ++++
 drivers/regulator/Kconfig                     |  10 +
 drivers/regulator/Makefile                    |   1 +
 drivers/regulator/mt6373-regulator.c          | 759 ++++++++++++++++++
 include/linux/regulator/mt6373-regulator.h    | 155 ++++
 5 files changed, 1062 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/regulator/mediatek,mt6373-regulator.yaml
 create mode 100644 drivers/regulator/mt6373-regulator.c
 create mode 100644 include/linux/regulator/mt6373-regulator.h

-- 
2.56.1


