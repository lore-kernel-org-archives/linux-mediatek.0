Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C52606A330
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i49voE9U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy/FZEiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=; b=i49voE9U9+xbSnPZxSbjmwJQLM
	8rWqn3ogTgeu61XZMOM2CfB4M8ibSnKvzvcSOaOz8DIHdia5nI9lzmdUYDHxGNvHUpfvE63XHE39B
	zmCPecHvB2lafdSRbduFcAgXby8wZXahO/Lt+6QMccec0PU7PEFrExg+PX/oUbJoaHdB90gNwWGiG
	1T1ox+w1Pl0S+s6T14ASpHEJDIN/CAByNSA+WRF5oKLAK0pg+qVPcmv4wCnLfA3oA3Cll3XrrtBcO
	YdG+Sqpp52TMDK2NY/IjFsWDs+qdkIz7UNxgiBhY9QyfTdMezezgUJoCd+DXB6OvovWptqqTqs2Ej
	kKamw/rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pA-00000000ox3-0ueJ;
	Fri, 11 Dec 2026 13:38:12 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0p6-00000000ow4-4B7b
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 13:38:10 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce1525052a1so323935a12.2
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 05:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996288; x=1797601088; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=Oy/FZEiIpHeXV7xMWMjH5OBOBz4zLe9P6lxG/0+4CH5AlCMqt4sKsKzIfZhjv5rb/4
         pRN5IRHShcBkZ+YYwVmJ24i9Wc/UXkqLpfrNucwQsBk8GJZaZ8MFtvhTN3QwvjbMjL5B
         NT0yMbVx7l83JRvki91/WbBZ2wmuDHM+Rx2ZQEhJGnOAq2auOuXgjG/cEnQbJ7F3oNz+
         1ysuqVlC1DzCiAifrRiUuV5nyOhFp9KKnTmuPs8y/nuMTFmRva7ISWKNCeFTGoVxljLa
         doc1lBcK+zrozAfLUEQYOO6nXX9ZumoVEJF4yl3ql3SFsXpKICMWy35WV6zU8J8JkhKR
         JUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996288; x=1797601088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=WVCy0nRlnIz2m9TEb+060rT//zFOULILNkQBJOUshbpExwPUwtwTmKjwGtzL68a5Lb
         GBc741EOJvyGAwkir8PYhWzBVjLU+eTxyKVEcnW3vBQ0TEvtYkMvz3U0AVv8Dt+PjDII
         jAySXsbPjwF0gtKx4nf6DTHnqo+D9w3yZAnVToF7nj8+sX2dz7T4bO+jJocDf9dHP+aB
         m3UHissozUMaiilJn5J0a2d9VA9U0lhjupLIVpoozvDmsZg8mC4uq2aCR4VlqJuvvHwo
         jAuzyVyD4N0PgB2BdQds6SRYMyQwbh+F2CSWEtmQ1zJdjSspjU0raHDEs4vtVJdiHWR3
         zh0Q==
X-Forwarded-Encrypted: i=1; AL+hErH5C+jmyJM6StZLYeSvDY/qNainP8qcBGeecMsTE5NVkQa4denecTu4KR3MpWs1uPCikMnz743mFM5TsrdEUQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/INwJnD8cvb5NWZD3IzwNNjzn+78aJllZZ/qn82dTCBNG9eO5b
	QU8xeIYDkSep3bigaHhmNaXdfJWcWDzghMgZ9J86jZ4xWI7/UkOz+lBd
X-Gm-Gg: AZFdTZcme1NPIXU+pXhqvdMVxXv+1Ex9nTXZ0zqAmULcw5Cge9uLFyb9AdOPfmoJIgH
	t4EuEyFjz9VtOKd18fm/JamevP8+cMpIo6ObjPLyhaVHcUSlkMFN4a1Cbcbrpl0FHBYlHaw+wsM
	UXmF7MZB9HuifT91xL/SQQExZqX3TBdEIdks+E1lU+1eqdyhb9Zg5x5GJkX0eV29LV9x04RXxnm
	4PT3idxTmCZ6M1QjMdKvY2+qpYzSaEv6alDX/QbBSFflKnvWRxFfsc0GS9qKbjhgYX0yH2axann
	NuysWpSxLttqv6y+N/8Xec/+kU6W/DSxi/kBblxX1ouvzUussyGeT2wrW6n3OPo0Uq6frh31YCH
	5+UPNZatvNhMFiibF9tT5oqUA6wM2RyXd9SFnPFk25DAuUBBPa2GWIgb+VsU1MeD0F1SV/pYfJ0
	3E5oI2EqVLQIvzPsWh8POWy0rLmONoyP6UyoSVhLsjS3gUoFyGrvu95jnbZ3qENyulqkFP5Hd7Z
	f5Foph1imKshb6niPvWRkRMYhFpVgvEvg8hhNt5GAGJsbl3xSKq4lOASDbxfJ33Khn30c8y+w8N
	BumWRGLnKSLAOzk08EINXjObQmyelERqvZO1VSxhmmymTRJ3pcLe4eJPonHI58O3pNHYweRGuSL
	chUPpyJig1hrV/KtMVcrjRZ1Dbe2C
X-Received: by 2002:a05:6a21:328c:b0:3e2:7030:9080 with SMTP id adf61e73a8af0-41f31e89eb7mr2742867637.47.1796996287687;
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 0/3] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 19:07:40 +0530
Message-ID: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053809_069077_C6A35C71 
X-CRM114-Status: GOOD (  11.73  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for Google Tarkin Chromebook, which is
 an ASUS Chromebook (CM1405,CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

This series adds Skywalker platform dtsi and tarkin board dts, and ChromeOS hardware prober for its
second source trackpad.

Tested on an ASUS Chromebook CM1405

This series is based on next-20261210 and depends on the Genio
520/720-EVK series v4 [1] and its prerequisites.

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

Aryan Sinha (3):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin
  platform/chrome: of_hw_prober: Support trackpad probing on Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 453 ++++++++++++++++++
 .../platform/chrome/chromeos_of_hw_prober.c   |   4 +
 5 files changed, 524 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi

-- 
2.46.0


