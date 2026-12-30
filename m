Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2F4606A68A
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 08:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=idleLv7e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tOyP3TZP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BbsYpLn9grd+8dlomIMNcV2mam5r5BwlIeOb2eWOBQA=; b=idleLv7eG72qi/24IhcvxmFVQj
	BLUq/8pf6s80kpQYgkXR9fkufjFn8+2h3vokMXhXxujAmf3EkjwXNmVGCDEiRXoxMKZC1HX+SL3S7
	JLcBxo7nlMBkDuJWTxRvBkZzh1+/FnoemNt+w5x88pzutqqJV0SAqu2IR1aqjZgkEhN3RMLP/DzcK
	QOV8RZTPbfFWPK/l9Zd6zQT16+zpUPvSoLQNMZuP2kFxKhueH1U9kHAoOriKPVpfK2zk5roWLOjZS
	PekA+GXieveicgd3Q2vhz0iJWp3InJ1ng+ONDkCLGjH9h9Y3jNwI1Ma9NAEk4lN+0T2o5qYAJZNvm
	alZzIfQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipI7-00000005GDV-1UM0;
	Wed, 30 Dec 2026 08:44:15 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipI4-00000005GAM-075j
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 08:44:14 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso19576565e9.0
        for <linux-mediatek@lists.infradead.org>; Wed, 30 Dec 2026 00:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620250; x=1799225050; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BbsYpLn9grd+8dlomIMNcV2mam5r5BwlIeOb2eWOBQA=;
        b=tOyP3TZPH4ac8wzD7QSS24PAY/xR/pjhR7R9uIeUsMjrIOKNDzr75cS2jMZsTRXuG9
         CXUC0Q2ZhTaT4Tt0JR2rFxd0iu8yRr1/UIPH4P7KwLj7PFQmFINDhnsf+H9wEFrHYeDv
         xLJh7uM1Ht65EZb0ffBb87/BY7SLmlprCHLf+DMABA9xeTxfdrdqnI+5Iqk547VPwEnX
         t4TovCbJ+sbikmn2NGUBwVrMPv0q33KbPLhjCGCWUwkkF4tJEMSh4w+9Ayubw2afIH5A
         9xjFnibkaofbAGbu5C5tE/G7AHShslOb1dAtsmsrZCcfvz9iw9SdH1D0r4uSDWc60ZH2
         9tfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620250; x=1799225050;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BbsYpLn9grd+8dlomIMNcV2mam5r5BwlIeOb2eWOBQA=;
        b=tm9KCdmO/h88tEJqflRWzsUIjSByFhiuvPr7dgJU+R6pvyrvqgGKcAABsooC4fm64m
         8TC/guWsG/61qnt11nr8NIxybEScCd3eMqiYLksO9GdTf7XsOPlJbAEUYMWeaQylPt9t
         9dfSRGGyeO/nnsjW5yDssV5Qgcp6agy7JALj/uyLGs+w57SWF/ljYn7YsDSma6p6nmWf
         y1v1eR1hCIFAJsRpCOyommSrsUmbf2xOoqIODV9HGQ9N2/ZH31KghkZHcUl4W48Kjuj+
         U/8ZICV4wYGFZNtBKTwSkqekndgiLRGpv1SnDp1A9f1ozgbNTQuJ4wqyOjA7etkjlaYF
         yahw==
X-Forwarded-Encrypted: i=1; AL+hErHcgc3xh5/SFet7k8ftCdKCF4A5gwjHY8koKISOxTZY9AjQm9vQNLFPysG87iBh+BvhXglHFOuopcLT+IZyyw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHe7fmoEJ3RIJMWBuVospIoI9aYmelFrcuz9zajuIPDQzog5kgl
	6uqQH+/q273WaKVSGIHCHX8rZmkK7N6GktPFWtyXhp6JGFAKZMvdtwpD
X-Gm-Gg: AZFdTZfu2gW3vYB5HRu3OIvZuoRMADwBuQSO1NvhRjvdWFVCcgEusk8kKvOGqUr2Sep
	NQkFHq459lDuqOgNvTcloYCU82H6g5AGy1EXDRATMu74jAnOuN3wpfvEsVH2uxxCsLnhrVcrAS2
	mFHiMApfaGKFPx/J5GwTiQ0XUYl0a3EEDGIidfgTbAiBZdFPKo+ZjJFwcS1KYTjGOK92ZOC/XO+
	w5rAndcPfgnSQ6Us74CGcS9xk/YeIO1Pgf5Tqzlr9APvsF4aB5EbVwVPsIzwP4iG5+Znq1hacoN
	PHYeg0JXY9TzTcwSY3Biwmq0qJsrhKrxjSfF+YFDcqcCjwAXZCOZzLaznegMWB4nAuU2Yb7hgbl
	2iRralxCxD0fNU167xeJGnKdF10uKYczCn3DqI9ZEMlFFL0eTPR1TZlt6aKU+firJskjDjd3Gae
	Hn14v5KiaOgRrdCEeX/zrpsZ1EgvERinx9Vmcnvvv0FrFwlHau/nygD6xpztw3VHACop0q6Y0wt
	yWWgJLAacNgDaGhxer4GdsloeEVUCQjYnvIEWfo8mGqqCMC82GyyaL17k1NA0c22dYsR71Sh0E4
	vR9wUZZm2PLVob1Zvmb8K2JUUZZnMFzDWLqVv/RmxjZKQV7QBSldQd4gOzR31SpffEh0fjg7ygA
	=
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id 5b1f17b1804b1-4bdd110009emr417473735e9.31.1798620250125;
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:09 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Subject: [PATCH v2 0/3] ASoC: mediatek: Add MT8188+WM8962 support for
 Tungsten devices
Date: Wed, 30 Dec 2026 09:44:03 +0100
Message-Id: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFPENGsC/23MQQ7CIBCF4as0sxZDMdDWlfcwXSAM7UQpBirRN
 Nxd7Nrl//LybZAwEiY4NxtEzJQoLDXEoQEz62VCRrY2CC5UK8TA/HrXL0uBmdOg+t6itE5CvT8
 jOnrv1HWsPVNaQ/zscm5/6x8kt4wz3t04SqFU5/hl8poeRxM8jKWUL9IHoCWgAAAA
X-Change-ID: 20261229-mtkaudio-c39688de5df5
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=1687;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=uwcH6y+WQ2Z9igr29G0npveYChfSX0AjksiEa/ze5EI=;
 b=V3x6AjtriD2WLLybVrR0HZqhyGB2jSHimDKmECbrUQpcrjKlmKB0Wmrvt+RZdGl95hiz/bi3W
 uk0X761xX9aBQS8xSSj3miId3QsUVxbIqCFeZZkJOGaj181bAyLaq5Q
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004412_124366_2ECE70CB 
X-CRM114-Status: GOOD (  14.47  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the WM8962 (I2S) codec with the mt8188
soundcard so that it can be used on Tungsten510/700 devices that are
already upstream.

The series includes 3 patches:
1. dt-bindings addition
2. wm8962 support to the mt8188-mt6359 soundcard
3. tungsten dts update to enable I2S and HDMI audio support

With this series I was able to verify playback & capture over I2S as
well as playback over HDMI.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
Changes in v2:
- remove 1st patch to fix soundcard when adsp is disabled
- add adsp support in the dts sound node
- add fixup_controls in soundcard driver to avoid orphaned widgets
- add ignore_pmdown_time to ensure mclk always gets updated
- add check in mt8188_dumb_amp_init to avoid probing issues in case of
  dual amp configuration
- use imply instead of select to avoid the INPUT dependency
- Link to v1: https://lore.kernel.org/r/20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com

---
Gary Bisson (3):
      ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962 sound card
      ASoC: mediatek: mt8188-mt6359: add WM8962 support
      arm64: dts: mediatek: tungsten-smarc: add audio support

 .../bindings/sound/mediatek,mt8188-mt6359.yaml     |   1 +
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   |  51 +++++++++-
 sound/soc/mediatek/Kconfig                         |   1 +
 sound/soc/mediatek/mt8188/mt8188-mt6359.c          | 108 ++++++++++++++++++++-
 4 files changed, 159 insertions(+), 2 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-mtkaudio-c39688de5df5

Best regards,
-- 
Gary Bisson <bisson.gary@gmail.com>


