Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5843C606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ICKgqM8g;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OGR0+R3U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=; b=ICKgqM8gP53BNvxEmH/l+1kz15
	13dtfH0Iay6wJ6G6pY4ew/KGvSeSvv85AqhU+6V1MT5aVHe2KfY6Abd1rHwmai15g2olK+4taZHLD
	Yjrz0xlKEkhK8vUfAllAcxgJ9sSnXogdSOKoFQ3j7tIA8il6lkPA4eP5fy4Iie3QRk1ga959laVhX
	FN7+GF5fzNPdpMZppQZwlMCL1gq0GcVGLgVJ11NepI9Cf08ilojCinl2SuD3OeqwoWCFl7aGeJlbY
	8IgNpz060N0ebBQESTQjdgw0jZ4n//SZ9zM7X1vj9caybBLFJqi5Iu9cInHQFcq20xxDa/gR79G5C
	PvBwZGFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEa-0000000EE1q-0FMg;
	Wed, 16 Dec 2026 15:48:04 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEH-0000000EDty-0XJB
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:48 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1562527f8f.3
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 07:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436063; x=1798040863; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=;
        b=OGR0+R3UWfavWtNMlzPXM7zD7M8+Sx4l6n9/mZLXmdDw93j7cuND3sZYZWhKnXDZTC
         Vn8llo/uYG4m1lm2lmwo6pz+a2X3PPN1WhQDtIwdBUwRQsVpYdvcBQzjVsCbpgSHY7lk
         LdrlluRdWz7oPnOS6VCfEJoA797qWXsTpwXUjJ2YJrVppU5m7cck7ZDlp74BkiP6AAgB
         vAZVd3+Ag15ULOmyKQ29anYZ65Q5KIeCA2IZ7CwPMqbuLQbBhQTcR06Z7DGXKiQk+FOu
         JspqahrUor1s37oqwoBWV+98TiNTdTV3ZX0QB4b/Xjk3o91exlgZWeXB0CY8q+ai0XE7
         r7TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436063; x=1798040863;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=;
        b=UILoQUZgr2MmIOoPgMC9LsJ0caxQ7VM2MqWEA8TxWBBkXZ2UP3Ci/vPE6O7Sly6Row
         N2eXKqRpYY7JgfrpYmELm3p4ypf298Uvxx0fsE0M7QVymGwOVuGbBgetwLDJzLdLtC+5
         p7WzeggU8UVwommaN13ttJtWvQIj6ghd4avtlhIaFXTzAk7VTi1z1sqB2kn57fpEl0dX
         SmONOlYbEMmTJMpzxBGYBb572hkkjgYA9N1UkCOrgy9Y/VNoVpCzCpUGqS7+8+NvpoSO
         pOXBNNLJ4Q162aGG01dendvnUkGJec53BZ+D7pbRh0Lby5svMPygKSQPK14mpvRznjZa
         vhEQ==
X-Forwarded-Encrypted: i=1; AL+hErE1/KQL7Ie03CUe6Ic12wCdxsCNsq/qm4Mcqy1BcV3KXmt5IJtFpTqnCQXWZcRJaWpXsdZGvLlY2h3HGZaFbQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHp7tRI9s8K0eLEa5v+/nEvN566qIjt27veF2d0/nAhVGWMB2uy
	3zPrDxv9zaUMitC3HqsaMxaGUskhKphjGz3Tf2q0x5kj+S+pCdphL7X4Dn1nHbnWwGI=
X-Gm-Gg: AZFdTZdQMwc5hRo9JA37Y3Jh/Z+wXi1th/ydoRnFSLmo9tuaYm0lTeaqfRfwmyTfAw5
	SwmX4oe6H5Z3uxYQCTVb5/lafamiQi85HJ28zN0jxJ8EUipsqc/UGmBW2PQB0q+ZUGG78NN1qX9
	drZDacxZfVtjMiAjeqlJ47qQgc4PKYXKttyvLekWp0vlmJwn69pZE+CwSXCz394Gr4pDwW5YJu9
	bF/yINrLVq5r2QK58bo77WO1kW+SRDV9YiPPJw3OnQYQ7UlKa8dJy0OvxN9AFORkv2DJxcjoVTM
	0pDvJy+VvGUmXQNO3cBopYp7rnKpXAF5b6lM7Yysm5v8/jOLrpBNE9kiWr8cbU9Pr8GJEoaIrCl
	hHqbXIBa9NqWvBgtWPIKEUtZB8WQz7YDEHzS1Dm85Y0K58b5J6Ntxd3JBUhZoYo/AFjF+LLZ5W1
	PIE/jCfL0w2MozokIcV6Ou7FBjePL602nOW7MYIrfPJKbT3eQ4X+5NTRLhHwUIs2Db4x2BDu4Nn
	lPoZ4IyhV0WQpc1n5pILmiiLCUWzgaeOWmIUURnVOJvBvlJlck8rl3x2rHMCBYfVyYZLdQwYe0P
	iYwYHDmwNaqH+etHHoMQQMyPt2T24HPKO/kjAAXJ9FyasbGoS9E4QzUzV+rAd9dlNyIX8cmMJnr
	0Og==
X-Received: by 2002:a5d:6f0b:0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4ea5d282ccbmr5524493f8f.26.1797436062423;
        Wed, 16 Dec 2026 07:47:42 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:41 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH v3 0/3] Add the MT8196 GPU temperature sensor
Date: Wed, 16 Dec 2026 15:47:37 +0000
Message-Id: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJmyImsC/2XOTW7DIBAF4KtYrEsFGA8mq96j6oKfIaYNcQvEa
 hT57iV2pUrN8kkz33s3UjBHLOTQ3UjGJZY4n1vonzriJnM+Io2+ZSKYAM75QFP9oCkcaZ0wJ3O
 iOkijnFMjGCTt6zNjiN+b+Pq253Kx7+jqnfm9yPh1aVV1PyPWFKRuTinWQxcAJGivNRtsr71wA
 pjhg1cevJUDC9JbUI6Tuz7FUud83eYvfMP2pT17WLpwyigy4AoFBM3EizXXU7QZn1v3xi3ijxB
 MPRKiEUrLkcM4CmPGf8S6rj/bDRhRUgEAAA==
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
 Moudy Ho <moudy.ho@mediatek.com>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074745_192989_A730C16C 
X-CRM114-Status: GOOD (  13.15  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes in v3:
- Track the GPUEB state in a driver flag instead of reading the genpd
  status without its lock (Sashiko)
- Link to v2: https://patch.msgid.link/20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com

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
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 35 +++++++++++++++
 drivers/thermal/mediatek/Kconfig                   |  9 ++++
 drivers/thermal/mediatek/Makefile                  |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c           | 51 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 114 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>


