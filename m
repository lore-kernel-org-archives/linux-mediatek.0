Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504EE606A6B2
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 13:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sh+7eXu9;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=WjZ7ur0z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T+pv5SxddygZXTooBJ4Os4SyCoZ0nP0J9QhGCHEAkDg=; b=sh+7eXu92w55h3ME2n1h7g4F3O
	JddFrvHczi9WnZzwJk39Moc8zvvHQVsVa/gNSeh0EL3u4mzg8pluRxnN+jkV61bShEWCl0c7BP1nE
	DaFK6iOUba7hswZe544EBNYKBplcaiOhfhlu9dTGFlIqgTf3Tdk6io6iw5ryAq4q5HBy6vsd0aoB+
	rN1YnzQoNeZyLv/lYS9xpab7cq9gbLXUonWaTxuQZMuvBIQXlrnrhk/dZYNIZNk7DKw+ePWNWLmMK
	TfpQztc32jjO0geY2lrcj3k94TumLxrPAv3UipEyc2gAD3kBJvTNeVdzibS/I3YlVh1x3tVG1yGio
	MDWlrnqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Ex-00000007hAd-09jF;
	Mon, 14 Dec 2026 13:37:19 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Eu-00000007h8t-18ZZ;
	Mon, 14 Dec 2026 13:37:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797255434;
	bh=G6797o3TI6IthFLlIunmGzXeeb3hLG61Kz4vxLNepUs=;
	h=From:To:Cc:Subject:Date:From;
	b=WjZ7ur0z/OKVqHPwDPjfCgjsM0jKNFucXOjHnV4GIVEpcnzJSKEk9mxPz+eii9M92
	 9yB5y9NmwjH9pMsCyyuK1d+y/VhpOrSjIl9R6T6FOEU0oSvXg8WgGc0wFnnyOll008
	 msAVjQh+gbwt7ZSF1CBvpYC4ExNBuWzdyctsZcqMH9ZJb4Hf2GEN56oCE4a0tSEj9+
	 TqjOHD/BNwYeN7HIBUsYtVv8jjemE5mIe2cOx2A9YtWECaWtyTwNM3DJeGIwmFsEEW
	 9O09rQYKK/pQ6z20/BA4YfLIJdcSBJw6FUII1qK26DzWSFZdjavJnq8wX6NQojq1Ll
	 nrHu9aYMzD52Q==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B3C5917E03CA;
	Mon, 14 Dec 2026 14:37:13 +0100 (CET)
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
Subject: [PATCH v14 0/2] Add support for MediaTek MT6373 SPMI PMIC regulators
Date: Mon, 14 Dec 2026 14:37:08 +0100
Message-ID: <20261214133710.2161662-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_053716_489099_2D47AB2F 
X-CRM114-Status: GOOD (  15.64  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v14:
 - Removed unused variable leftover
 - Fixed VMCH EINT polarity disguised as pulldown (after rechecking,
   that was not controlling regulator pulldown, but only polarity of
   the eint)
 - Added missing MODULE_DEVICE_TABLE (oops..)
 - Removed ULP mode support from both driver and binding (not enough
   info to actually implement that, and it actually was a development
   leftover)
 - Added missing IRQ_DOMAIN selection in Kconfig for REGULATOR_MT6373
 - Fixed set_ocp rejection error value, now using -EOPNOTSUPP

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
  dt-bindings: regulator: Document MediaTek MT6373 PMIC Regulators
  regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators

 .../regulator/mediatek,mt6373-regulator.yaml  | 130 +++
 drivers/regulator/Kconfig                     |  11 +
 drivers/regulator/Makefile                    |   1 +
 drivers/regulator/mt6373-regulator.c          | 762 ++++++++++++++++++
 include/linux/regulator/mt6373-regulator.h    | 155 ++++
 5 files changed, 1059 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/regulator/mediatek,mt6373-regulator.yaml
 create mode 100644 drivers/regulator/mt6373-regulator.c
 create mode 100644 include/linux/regulator/mt6373-regulator.h

-- 
2.56.1


