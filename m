Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28613606A695
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 14:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eizUrMcm;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gCTBL70T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=; b=eizUrMcmNu9vT8tTxR+hwKbTyd
	09xQxO5OOrbHxorX1IUaapGv+duDl0BBAT7CtcSl8MM9rBveRaLN8UDBd0HxsLgV8jTEzDtgi0aOh
	APg2wI3zTbz9tmgFf+Z+u+ppcrzt1bNu0oM8lKu+WcffyIgpNUZtXtPpWeT9rr4pJihGjXad+optQ
	LhK/frNe8GYC3/O3f1oqlm38HZiY/Cu5wUff4ovjZ6DZ27OwsZ11kW+eQhixHEsQ63eGdFEES93x7
	joXThUf974uZ+nfIut9whD0MofV3wyQVtOWKBuWol0aTPsps0az2NAeX+Zwhv/c7Qu3he2iAHSgxu
	IT9T2nbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EO-00000004qkI-3WsQ;
	Mon, 30 Nov 2026 14:19:48 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EI-00000004qhE-3yGa
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 14:19:47 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso130106955e9.1
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 06:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048381; x=1796653181; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
        b=gCTBL70Tk452FpzhODfBMzSZAXITxdy2v+Qku9J6FzeBlQIKbgbJ3B4HH4fYm+Gxal
         2Lmnv8uvQzwpoSmuKS8Ty9PBNB9UCjSqMMpF1P4BiSzI1oaYkzLTDrDoTFlid6JnY4ea
         4DwQn1KLdLTYqrgSOIjYiU7Z3e0NJbBn1RCQe/UPHjfse9Zhw0kA0/9adb9JXn53l8S4
         lPQrExeRksd/0w2au4QrUMU5lvuWJMcM/tj9eVZy8qqu4+aHuryUZCshOyWJaUBHcdlq
         meRIlzvtdGi+MrXBNbb0COTKDLinE3vhYjxiIuZtHH9uKmcnQlMEaoEdJ8IAfpEXyXJH
         YmXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048381; x=1796653181;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
        b=j4b3M6/C0zwktHutyaNUJ+wjPxaUzA/W95NnnI+ihuJ/X9pn31UzZ2kaoq3eJt3kwD
         d0nb2ODIjVXPyDg5PoJMsWMOPIozlmmMzp/wtk+MfhjvdYhp6oeJXlmsmHiSDpbe5FBz
         yim6pCH60uahuPbD8PLuIkZ7BDfncmDkjY1IULYT7WZaJcRR45IOo9d2+RrNmH/LgbR9
         7YNBVpYvdR+rBuBMvul24q/T2UXYy+0ZQkBekrqP1fPTYmsenOcFxaDRK3p3QTmeUbdj
         ArPby4uy2LkKD5PDOvPtFCl9aWZm+JWcV6UNTrLJi3Cxv1sp/5TtId8A9Gcgo2huVdcu
         qHeg==
X-Forwarded-Encrypted: i=1; AL+hErFt5H3GWO5trwenGjNj1LVNkYGnGmYJVOb1T9bgjJil8TItH9KPzRpRgFlJP0lrbt3voA2ovMrSUTSK5iv5iQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z93zYg/mjz5DdRHmlkQ0MIjHbHztMvTbYXOlo1uv6zxM7Wj9A5j
	Q5DzspwSfGb8zGFxn7FTxwNa4OeMUJVSyd9bHXdq5kpqqhcMR4oltv7u69iiY/S6KkJsw6pEWwr
	rxQj4mzw=
X-Gm-Gg: AZFdTZcn8U/t3GyjrN+MzBYnMObt9C2n/Y2/qje39Ny9fGklrbcgdBwNdot8/mJDeQb
	7jXXG46HAHO/hyk09ShhK2NGYtDVBP+HTKhPafwvszptPc6sIh/6W0ky5qJap8sFzAe9T509KYb
	lSR7nFabonjV9iCd1k1i/APJtQa6bgnGEZhdlY2ZIvZS5VzCel9ExqD8sxnWw9ADacAPzFLwUDz
	WapclQ1uURRNzAddf0/TaAEKZdrXBX9+9CR6BgEknFtk51QaBpnl5IvT+rijgBrh5S0g240JyFh
	G0z/g6veQVpo1fpEzdOHFOJ0gXLFrx3pwetrHi4uOAPO9l9jIM7REVZStEdPxRN+nw6KNbW1ac7
	H28f6v+9ljKXFvchRg4N8nAp2Z6ZzdkZhA42U3b6Eaff5oaZWBaP9ZO81u23rN1GiDS/Fydz61i
	n1Oa9LWIN7I0DPciusrGVm4yvUO3EC1//HDdr619leyUbI/i+h+e3O1Hp/BntBT1GGB6Tuec/F7
	CpaYODGt5BUGuh8bILpwBnxrbQM24UC3ZJB3wjqp4aDGQMz5Funk1f+twNVXFMfSf0qpePARFkM
	Xx5v8Jzy/XSc+Kp8LZPnO2c7op/zuw3lBAhCVAAn+m5wJ2ZONTkiWqB0
X-Received: by 2002:a05:600c:5303:b0:4a2:1655:87db with SMTP id 5b1f17b1804b1-4bb88785d2fmr652202725e9.0.1796048380687;
        Mon, 30 Nov 2026 06:19:40 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:40 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH 0/3] Add the MT8196 GPU temperature sensor
Date: Mon, 30 Nov 2026 14:19:30 +0000
Message-Id: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPKFDWsC/y2Nyw7CIBQFf6VhLQkgD/FXTBc8Li0qrQI1Jk3/X
 bQuJ5kzZ0UFcoSCzt2KMrxiifPUgB465EYzDYCjb4wYYZJSKnCqN5zCgOsIOZk71oEb5Zw6SQO
 orR4ZQnz/ipd+57LYK7j6zfyNDM+lXdVdQ9YUwG5OKdZzF6TkUnutibBH7ZljkhgqvPLSWy5I4
 N5K5Sjqt+0DautZvb8AAAA=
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
X-CRM114-CacheID: sfid-20261130_061943_006683_53CBD85E 
X-CRM114-Status: GOOD (  12.28  )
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
 drivers/thermal/mediatek/gpueb_thermal.c           | 52 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 109 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>


