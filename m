Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC320606A6B0
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 15:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YWGOODS0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ieOYR+15
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pmcL4v1tGufNoWQ3D69ZsSRcXp/EtixBSZ1b+Fe7iUQ=; b=YWGOODS02MnqvQDaite5DjIo/y
	2Dp7WLLAMSTExuqiIg337K4XSBnL8c/Gs/3mWjafz9wY0Mb125ZxJkJYu0wm9GnHxZdyTi8NQSYg2
	1pLwg5cWX5p2xp4GBbiv39jiOgmp++uCd6ET2ltkxpdK6kOTUV/viddYfiLsvJqjKliWkbcq3Y24m
	q0PAlvva+VaEc0/K4umP0U3BuG9KFfOaPxWln9qMzVvy+ZXWiDSPi9OxZrq/JOGi+V8DQD1Vp2b4E
	6ijljljijHmWaln0qn2/mEBUXY1XSDotZgbqVQko+bexIVG4k7kIsJgCxZGibO/rFVashq+f7socG
	KuH1J/aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaavD-00000006Hnj-1vr6;
	Mon, 07 Dec 2026 15:46:35 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaavA-00000006Hlc-21fU
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 15:46:34 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-49d05d51553so23727475e9.2
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 07:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658390; x=1797263190; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pmcL4v1tGufNoWQ3D69ZsSRcXp/EtixBSZ1b+Fe7iUQ=;
        b=ieOYR+15rO5taGdAOE17KhjVf0n2+IaymmFiSJ4CQhm1JDQo1SAqompvMIl1zDuXYL
         1BouHRRI9ZAwSPx5Gi/yRw0u9/EIiG6jKS+uCAoc2RDly/9+2/s6xfaO4NbdXsJlk06k
         52jircMwYiXkRPnOlocvjvorbuP7HeWS1zHnRbevoXfceje6ageCDrqalK0+6ZBbHxnG
         MrcHtM2klBU61dJlSODnA4gs9INp/S/VX3c/83dv6RmORhtukfdG8P+5gSCpffC4uOHF
         rx5CEnY0N1yCapCzIAcMFzQAZz8WGQM8kTGXCnXGjFPRETbJ6GcCHb8VxytSe94rjXYO
         TA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658390; x=1797263190;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pmcL4v1tGufNoWQ3D69ZsSRcXp/EtixBSZ1b+Fe7iUQ=;
        b=TC4Q1X6e1rJWGsFNjDpcVgJO5EfIT7h9gD3FFWaSUq5T/njl+PPZfyc26r4d3OMIDT
         Y/Vo6QLc7Wyvt8Oi2gsXHH958Kr5Nmerq35FlBEtyrZFqcsvGSehFrLakgyOk9ATFGta
         OiJI/GwtaqWBwl/ymjB7H6R/NavepzJGogMH39t5/T4jM8UkJkBM+flMiJ+hcch/zV/8
         nrD8PMWiQipxYPO96Lh43XioNIPItR1k5dWiMATvLgDhf0hU25ojhS2j1r0WrOEV7IlQ
         gfQvd9ONaeaTg0U9cKOIxZo3lQorvTPRyrL2qq45eerLbWHmZvRFh+zXTvsUxbmag1VL
         Z2kw==
X-Forwarded-Encrypted: i=1; AL+hErGTwYtpjduVCp2GFzUjHy95ujFF398UiMipDUkFW8MZPcKioHcfdvYPxy5tmxK92p/axwFsbqJRhaZFGgCWYg==@lists.infradead.org
X-Gm-Message-State: APuU4Z85wR/sT5XM0mQk9kaNPZc9SmXPco14Vrw9AIZaM8BLLHULN7rM
	oqSgyN1Q5uI3uqKNCyCG3aujzFQ2K7UVdJ1BcX254KSHp4jXHkzpFgvRF5eqcawFPDU=
X-Gm-Gg: AZFdTZdGRoUrxPjpkLXmnGO7PP4aa1T+tgHQi7w2inze5pnGp1psN9nYuBuF9o7m45q
	NcSVmWdefJPZ1SJ9YkroYkKvFVEQ3bKA6iV7dAxHDpG7/1nDG7gTFlRJFagk6y/nf4zduErdZOk
	chZRHRHPrwhrRpaK4Iy5qVDpCuzZ305xvMN6FF2fNbkJF0DCl/XPSGsbZ2Nq5ghqHgzB2Tx/JAn
	O7mXZDxbcXL0f/21mjsKtfWcd86BfmbHEhduD1au4bJBboeHm+RE4U57iR7au+7N4VIdJ0mrDoJ
	lbYlhZIzut4XBcSXLQJnAo7sTxsD+aK3T9GceTpMQd9Hsv2jUQ4JNgKJ3CPID3zcmiopwxdLJKH
	lQYpa0uazvw3dcbRbCOe5L62LQNZWjdUYkEl2WlBxh6n5yEVKXeQ1SMwPKQNsBYVFgrw4D0KzTg
	HddD2EtB0ImagABW9U0IuXOy7n7UEq9HD8sWkj7lVF/bCVkWmRQLBuVAoDYl5xP/bnPkV0OnR0q
	bflZnVFiWMeOWasYkfUQ6VzQ8C/5PYzcJ59fsgdEGjqlTru5S68g4anunp4HSZR24/PhuBfzqhJ
	Sdr95loxZJzb4rhEcoo1jI7x4SpAC/9u9XWAZeOSYhDbrSJWWnk5LvS2
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr196841445e9.25.1796658390080;
        Mon, 07 Dec 2026 07:46:30 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:29 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH v2 0/3] Add the MT8196 GPU temperature sensor
Date: Mon, 07 Dec 2026 15:46:19 +0000
Message-Id: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMvUFmsC/2WOy27DIBREf8W661IBsS8lq/5HlAWPS0wb4hSIl
 Sjyv5fY3XU50syZ84RCOVKBffeETHMscbq0IN86cKO5nIhF3zJILlEIMbBUv1kKJ1ZHysmcmQ6
 9Uc6pDzQEbXXNFOJ9JR6OWy43+0WuvjB/jUw/t3ZVtxpYU4i5KaVY911A7FF7rflgd9pLJ5EbM
 Xjl0dt+4KH3FpUT8KKPsdQpP1b9WaywzXTH/5nOgnFGHIUiiUFz+WnN4xxtpvf2DcdlWX4BDOF
 yXw8BAAA=
X-Change-ID: 20261115-mtk-mfg-thermal-9f4a7cc786ae
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_074632_837192_55C3F9E8 
X-CRM114-Status: GOOD (  12.44  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No mainline driver reports the temperature of the MT8196 GPU, so a
thermal zone cannot throttle the GPU when it heats up. This series
takes the temperature that the GPUEB, the microcontroller managing
the GPU power and frequency, reports to the kernel, and makes it a
thermal sensor that a device tree thermal zone can use.

The usual way to get this temperature would be to extend the driver of
the SoC thermal controller (LVTS) to its GPU sensors. This series uses
the value that the GPU firmware reports instead, because the firmware
already reads these sensors. Any read clears the flag that marks a new
measurement, so this flag cannot be shared by two readers: a read by
one makes the other miss that a new measurement is there. A prototype
Linux reader of these sensors often found the flag already cleared
without having read it. On the test board, the value that the firmware
reported stayed within one degree of the average of these sensors.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
Changes in v2:
- Drop the <linux/mod_devicetable.h> include from gpueb_thermal.c (Uwe)
- Link to v1: https://patch.msgid.link/20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com

---
Alexandre Mergnat (2):
      pmdomain: mediatek: mfg: Expose GPU temperature
      thermal/drivers/mediatek: Add GPUEB thermal driver

Moudy Ho (1):
      dt-bindings: power: mt8196-gpufreq: Add #thermal-sensor-cells

 .../bindings/power/mediatek,mt8196-gpufreq.yaml    |  4 ++
 drivers/pmdomain/mediatek/Kconfig                  |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 29 ++++++++++++
 drivers/thermal/mediatek/Kconfig                   |  9 ++++
 drivers/thermal/mediatek/Makefile                  |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c           | 51 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 108 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>


