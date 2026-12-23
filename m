Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E06D606A687
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 09:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rcym6aih;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfzGufLC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=; b=Rcym6aihEKNx7keYtSXUs7qIgp
	Ib6rj7F02qhwo9Ph9stJonvCQaNYDPp4htkS+BuJNCHsmyUhngpWEs1bWUOY5KJYV2GV55K+kmvEH
	94aw3PIL73bw6Bg0Y4iPegOW+Hf63gQndnZHf0dyfJQmQh41qrHVffNYvZcxhExv4PahkNEH5rwOB
	z/xXpr6WLgxB7C1JpNvl345pvNusAkSXwrdnwiXNvIN1Iv+JYh48quoetmH9GUcLl6NxdeMGzClCu
	2ATJFAkL3f0fni/ukCDA70uzcomRwSFTWuzJCIGfIjY3O+RU7OWJ76DkSGq3r2Yu5tYvbxndXM9+X
	YA/RF0Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5e-0000000CvpW-48Jy;
	Wed, 23 Dec 2026 09:56:58 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5c-0000000Cvo3-0x4B
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 09:56:58 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1114175a12.2
        for <linux-mediatek@lists.infradead.org>; Wed, 23 Dec 2026 01:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019815; x=1798624615; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=YfzGufLCd5Ort5kvhmJF+U8pfoqlXdLXyOZTdyVfXVQxIPkcUj5XiuIXduSn20YQbh
         6L6QwnMdqCrBrsRQnJfU2qNu6LoLC/C7ROm3H5A73rf3oylD1R4sKYjYm51nV+GD/2vd
         OogUmZwgGF39FNzCuAIBFdCKJK+JQKcaIiEiIsF5pVOrkLxZlGm/UA94kyXAgy8dcEpf
         ZFf6aF30J9A6Fzgpgk9pNCvRklxCoDXIEV5mY3nPc845PYy7db+9jvQBi4VTHTE2AiSm
         G88FFo2z4GMvZZw2F3CCFbvk60kClTOZ6bqaGwikg6kVC3DryvY2N0g9JZQzMeGvRorO
         uLMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019815; x=1798624615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=TqyndmcSqu1ffYLtCnWPKPBR6qBC7eplU99OTepTJ8ZGovHIjjgcnespL1lrKmHj31
         yJcxnoZPjD+k1BgCWfFXOTsZg3Go4fQ4bTjpReQ31SS7oGI/uELEKtZU+5DR5A+07tfs
         D2VHaeduwcFc2VDDlCH1oExlyz+9IjanOs/1ERV9WDKJ9xXtgZNkgIpSkF8gfKuN5xhK
         p/h7A1dbtYJtleH/wJ8t70mPnxkklHBtlmQQl+StpPNmgypGyXaiRXxHDSMYT9moIkqu
         yPHfGgA2Whn8dxKzm6WRDVFFeI7jmCCptB36avovaeMjEfz1SnKyM/lmsXYeX+l6AT5Z
         SrgA==
X-Forwarded-Encrypted: i=1; AL+hErEoeKL9vu00oZuECO9+1W7mJSnaKAsG8cUlUM32qZ4g5hE4cdKvJT8hg0XGziBUIjSthoC9Igibymc835lA+Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uECneStbzCACwdWIL/J+NfgxW1V+qeW3c8qxUEuspMx0SIocfnG
	ewBjVDouaFtiezAoe9Y9ev++7tVq3sBL+a9m3xzjxmKNRQ8ZROMfbvCH
X-Gm-Gg: AZFdTZev+SqXXqvKfy1d7BZ8zjnLFe2cl3rVDP/8iXiXpJP0WI5UaTiV3ovbFhCFYlk
	K5Ff34sa1vn64/91pgFkjWpIZli33MMCmSOPdAj0KhHRAaQRAvHX42PPULe+j/Z0vU+VqeLMvId
	gT5+T7bT3rWwyFAOi3Z7G0ZjFoJG0Dg6JyquSmh0Y8JSvCSjjyopVbs5nBxJVgK+9n8nncoO+xn
	UkiYVc1BPNS3XQdka8n6kbFN0rJoK6+ChcAtKarZzDLbKY2CIABL53dh66G4eazKd6w7tt6nJYF
	95KbiEe/3Ij1bhNuxp96MnAPC1L1r9KqmNNMM37Lweu8TgXZKYxnaFos3oNn50iW8C7Lx2xz620
	hz7wSYy8R6Ewk5SQ52yJ8KjOFab1C0ggMKZdLFwgUmHOqSU3Chw0Wthn3pQ+tGh1dVdgvqfYalo
	KT+yZv4M6mtmJh1Lw1+/gpk0HuV8usQmntyBJr/qB0bHVohPRItkYxb+IrNvVlhA+AWcpE/6OSn
	5Fp1v/5RI9Y/GHtGheXyNzRAbjyao3aMJe+7fKP60uEtaxveJY+16wLfoECYflxrelytT2iCrCL
	SeCeSUBE00725bkuzrCgaJyo9Boz/3Np3369qSPrK43ftlpvYZXgD1KbkQY14Ik=
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr4518964a91.30.1798019815030;
        Wed, 23 Dec 2026 01:56:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:54 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
Date: Wed, 23 Dec 2026 18:55:27 +0900
Message-ID: <20261223095529.953352-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_015656_375960_D871282D 
X-CRM114-Status: UNSURE (   9.17  )
X-CRM114-Notice: Please train this message.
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

Patch series [1] added support for the MT7629 TOPRGU reset controller,
which made it incompatible with the mediatek,mt6589-wdt fallback
compatible string.
Additionally, it appears that the DTS patch [2] from that series was
not applied.

Following the same approach as [3], this series fixes the compatible
string in dt-bindings and dts, and adds `#reset-cells = <1>;` to dts.

[1] [PATCH 0/3] Add MT7629 TOPRGU reset support
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-0-c124bf9ac273@gmail.com/

[2] [PATCH 3/3] ARM: dts: mediatek: expose the MT7629 TOPRGU reset controller
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-3-c124bf9ac273@gmail.com/

[3] [PATCH 0/3] watchdog: mediatek: fix mt6797
https://lore.kernel.org/all/20261110-6797-wdt-v1-0-7f07755b6074@protonmail.com/

Akari Tsuyukusa (2):
  dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
  arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add
    reset-cells

 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 arch/arm/boot/dts/mediatek/mt7629.dtsi                      | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1


