Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5B8606A330
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vjotYFLi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0TqcwSM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S2N+hgveZWGtKtdf42vjqgRnfMccXgCojx4FUc5Q9r8=; b=vjotYFLiaQ27xOOGVHf4Xp1NhJ
	6bAmRq7mKDDvCOMmGb+sBmeBIJ+3AgbR5wYNSDpVVmRUOok4p4pK86N88M6lQaVFzJuuQ2SU+HHGv
	7bX++4BfOI6tSJKAVi9icLIraWcf8A+7OLFyKasoojQxzbQEy1LwT9ajQFDUXyx2lFGILE2ESLMB7
	tW7DaYW9pnfad3UXzyN4mEnXmsv/LLgZHRrCyCjfQVa9m5x1LwNx6dTxvF1aNwzx8dgZOT5ClgNAG
	64syIpF7ME5dGTHR+rRXWyEBbiNxwNRZAStLaTnpmyJBfPxoPF8BF5JA8Z54+FXFB40GiP/Wlu1+Y
	XekNIhGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0S-00000006Yem-2Xtb;
	Mon, 07 Dec 2026 16:56:04 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0N-00000006Yc1-1S0M
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:02 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2388561f8f.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662557; x=1797267357; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S2N+hgveZWGtKtdf42vjqgRnfMccXgCojx4FUc5Q9r8=;
        b=O0TqcwSMrH65NW028p+BSE1nQy5qvR/dQSyNH9Kx5zj7J3RzUlaQm5pQQi6LSrYOUl
         q5959x9V2fqsxvojSj+nelwTyNxur/xUCDRBe27Elo4hGp2L/bxzhKtFAHXfdJgqCk+X
         9YzGkeEfl0BlVSzwUOLerf317xG1rx2MJkK8RxIv/I4u56XfifU2gzGiw3993Dx+sSLq
         50n1jookBejw88yPdcZAnqg2BDq/qqzzT0fxzXgIi92WMFEouevcvLGDcktAmM3/x1AB
         UJLigGr1h/7iNmGi2E6rtD8Ed9i0yN7zZoRAzkYnSP1YNMNWfegKA1cC+TkGNrbXXRN8
         +UcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662557; x=1797267357;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S2N+hgveZWGtKtdf42vjqgRnfMccXgCojx4FUc5Q9r8=;
        b=J/vmUYsweI+6pASTj01bAKGY3OmW7uamXqLekulHD+DZq3pOHaxSbFoUTMWdN5YnBo
         FBWyJva6Qc4mOEdql2sgKhRQAXeUJi1i2XwlWOXYRDzdCSLQUxCWCf5Dvt51Ce3lyhzU
         pTBnIHeFsEpmkmJeS3Ds/chQW73OcnneIqeWCYMWgGPi766+T+rv7flpGPDuFWijIsvM
         810qv/NhSEUersNLKIV+67dUL9sy4oEJ5DSVjhQ+3h/ocBNJq9Fs4j/lDoMMN0h6Ezkn
         jutsaYU50X3RNabQn4W23T84A9TMGVr6J7H/YPH12z5c0uRrMkSNg1taeOpBA5T4SxIi
         loFA==
X-Forwarded-Encrypted: i=1; AL+hErErUqnIYTaptmLNUgwkKcU8aMidWsRCYQ1q3f4OtQxR28XWqvrZwqpl+wA3ASmjEUTrGORiw3XP9AzmqqF9og==@lists.infradead.org
X-Gm-Message-State: AB4q+uF6l9qGSNqrcXw8CP9aEGS9ILEaXIvVPb5fcnV4x1E1IHxSvAdD
	O5f76jR8JA0oDzwP8q9Ysln6BsZGChAVshTCJ8CKPMi8WXV6Uj4S4SW6
X-Gm-Gg: AZFdTZf9lpUQ9SKjCCdgtfzK4HiJiIA/2i0aIKKZ30dVMHhEUutJddpF0l5yAVQZ1yj
	V9jJUhnFburnOgxpwfmnAxuxW5EALtPg3+4B4Meg3/mWQK6fGK8w61+ZVwqbxKJq5uwX8eHDwTt
	NFh2a4okvTt7s2BDZAhIkr/UM6Vg4lpioqc+Biht5K1q/vFa9Xknust0DB5obkYR+EzSx4pgs9t
	bER70MTJ3Q2Qecm1kKjBI4XsmYbh0zm2d+3XEPFK27YbgU0qLqQFnSsrcnQ7X9LU70+01Vp4rli
	vNnfwICWCbDT20wQgv2kpMo361BrAb/bj8di5xMyUbKKIiOdn7YXRyvnXVkpPi9tePOCLknWfmK
	GizXoAN9nw55Zn8yzJkZrfOPnay+ReZfOZFfa9yaUFBeHMFOityrjqK1LRByvEODBDVsavoqpEJ
	LDqYkjeRZoBBE25B/w1OG3N1x27BwLjRVuWZ1xfFPxG7Hon9JX5KJly4eLgwfNueO2LjTg9wvKS
	v1SpNoTYX0bfrkNBJEFgcLeZ/7leLAqNF5jkrE4qu15BFoVPSJgP7y2rGCqHiPPa3NSqNAVQHKJ
	WkLZTHnGkq72vKWboJ7TW0ov5pmvgOIq0qlAeWDl3AmesK+l2AtnQWNCPzSsMbl5xnc5uL/9
X-Received: by 2002:adf:e189:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4d1e9b209d0mr19956735f8f.35.1796662556536;
        Mon, 07 Dec 2026 08:55:56 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.55.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:55:56 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Subject: [PATCH 00/19] clk: mediatek: Add MT6895 clock support
Date: Mon, 07 Dec 2026 19:55:48 +0300
Message-Id: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDVpK0pdRSyowfhPi0jE3RXLb
 /HeBQ4toYMsuMDiQY6W2UOEAZiunFtkVHuD5FIJwTUz48CmTaU6ZpEqeVJLWSnNwQerxYbOb5Y
 Xv91e9Wi29wD3/QBgCLmkbgAAAA==
X-Change-ID: 20261109-clk-mt6895-36a07d22b690
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085559_429136_D2B4E94E 
X-CRM114-Status: GOOD (  22.59  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the clock drivers for the MediaTek MT6895 (Dimensity
8000/8100): apmixedsys, topckgen, infracfg_ao, pericfg_ao, the I2C
wrappers, vlpckgen, the GPU PLLs, the UFS clock controllers and the
multimedia clock controllers (mminfra_config, mmsys0/1, mdpsys0/1,
imgsys, camsys, ccusys, vdecsys, vencsys). The infracfg_ao and the UFS
clock controllers also provide the reset lines of the thermal and UFS
host controllers.

Four of the PLLs and nine topckgen mux gates on MT6895 are shared with
other masters and controlled through the hardware voter (HWV). MT8196
also has HWV muxes, but reports their state through FENC, which MT6895
does not have for muxes, and there is no upstream support for HWV PLLs,
so the first two patches add ops for both.

A PLL or mux that the bootloader left running without a vote stays on:
it reads as prepared or enabled, so clk_disable_unused() clears the AP
vote, which was never set, and the clock keeps running. The MT8196 HWV
muxes and gates behave the same way, so this is left for a separate
series covering all HWV users.

The vendor kernel for MT6895 does not describe the UART mux and two VLP
muxes. They follow the vendor driver for MT6983 and agree with what the
preloader selects and with the frequency meter on the stock firmware,
see the topckgen and vlpckgen patches. The gates of the second USB port
and of the UFS host controller and UniPro get different parents from the
vendor driver, after tests on xaga, see the pericfg_ao and UFS patches.

SCPSYS needs some of the multimedia gates as subsys clocks to switch
the multimedia power domains: the SMI common, larb and GALS gates, and
the gates that clock the ISP and camera sub-blocks. The bus protection
of a domain is only acknowledged with them on. The controllers that
hold such gates have no power-domains and no runtime PM, as on MT8192
and MT8195, since SCPSYS could not get its clocks from a controller
that waits for it; the others (dip, wpe, ipe, venc) use the power
domain of their block, as on MT8196. The list of these gates follows
the vendor DT; on xaga, powering MDP0, MDP1, ISP_MAIN, VDE0 and VDE1
off times out with the gate closed and succeeds with it open. On
MT6895 the gate registers of a powered-off block read as 0 and ignore
writes (also checked on xaga), so clk_disable_unused() and clk_summary
do not hang on the controllers without runtime PM.

Three groups of clocks are left out on purpose:
- the bg3d gate of mfgcfg: the vendor kernel registers it, but nothing
  uses it through the clock framework (gpufreq drives the GPU block
  itself). With it closed, the mfgcfg registers fault on read and
  powering MFG1 off raises an SError. It belongs with the GPU support,
  where it will be clear whether the kernel or the GPUEB firmware owns
  it, as on MT8196;
- the audio (AFE) gates: they share AUDIO_TOP_CON with the AFE and will
  be registered by the ASoC driver, as on MT8195;
- the three APU PLLs (apupll, npupll, apupll1): the bootloader sets up
  their rate and frequency hopping once while the APU is powered, and
  from then on the APU power controller turns them on and off in
  hardware. With the APU off, writing their registers raises an SError
  (checked on xaga). The vendor kernel does not register them either;
  they belong with the APU power driver.

The display gates of mmsys0 and mmsys1 are registered by the mmsys
driver, as on MT8196. The mediatek,mmsys.yaml compatibles and the
mtk-mmsys driver data for these blocks come with the display support
in a separate series; until then these clocks are not registered.

Tested on the Xiaomi Poco X4 GT (xaga), together with the MT6895 SCPSYS
series and the mtk-mmsys data for mmsys0/1.

Parts of this series were assisted by Claude Opus 5.5.

---
Alexander Letuchiy (19):
      clk: mediatek: pll: Add ops for PLLs voted through HWV
      clk: mediatek: clk-mux: Add ops for HWV muxes without FENC
      dt-bindings: mfd: syscon: Add MediaTek MT6895 hardware voter
      dt-bindings: clock: mediatek: Describe MT6895 clock controllers
      clk: mediatek: Add MT6895 apmixedsys clock support
      clk: mediatek: Add MT6895 topckgen clock support
      clk: mediatek: Add MT6895 infracfg_ao clock support
      clk: mediatek: Add MT6895 pericfg_ao clock support
      clk: mediatek: Add MT6895 I2C wrapper clock support
      clk: mediatek: Add MT6895 vlpckgen clock support
      clk: mediatek: Add MT6895 GPU PLL clock support
      clk: mediatek: Add MT6895 UFS clock support
      clk: mediatek: Add MT6895 mmsys clock support
      clk: mediatek: Add MT6895 mdpsys clock support
      clk: mediatek: Add MT6895 imgsys clock support
      clk: mediatek: Add MT6895 camsys clock support
      clk: mediatek: Add MT6895 ccusys clock support
      clk: mediatek: Add MT6895 vdecsys clock support
      clk: mediatek: Add MT6895 vencsys clock support

 .../bindings/clock/mediatek,mt6895-clock.yaml      |  151 +++
 .../bindings/clock/mediatek,mt6895-sys-clock.yaml  |  119 ++
 Documentation/devicetree/bindings/mfd/syscon.yaml  |    1 +
 drivers/clk/mediatek/Kconfig                       |   80 ++
 drivers/clk/mediatek/Makefile                      |   13 +
 drivers/clk/mediatek/clk-mt6895-apmixedsys.c       |  128 ++
 drivers/clk/mediatek/clk-mt6895-cam.c              |  192 +++
 drivers/clk/mediatek/clk-mt6895-ccu.c              |   59 +
 drivers/clk/mediatek/clk-mt6895-img.c              |  147 +++
 drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c     |   80 ++
 drivers/clk/mediatek/clk-mt6895-infra_ao.c         |  131 ++
 drivers/clk/mediatek/clk-mt6895-mdpsys.c           |  122 ++
 drivers/clk/mediatek/clk-mt6895-mfg.c              |   73 ++
 drivers/clk/mediatek/clk-mt6895-mminfra.c          |   67 ++
 drivers/clk/mediatek/clk-mt6895-mmsys.c            |  200 +++
 drivers/clk/mediatek/clk-mt6895-peri_ao.c          |  107 ++
 drivers/clk/mediatek/clk-mt6895-topckgen.c         | 1270 ++++++++++++++++++++
 drivers/clk/mediatek/clk-mt6895-ufs.c              |  104 ++
 drivers/clk/mediatek/clk-mt6895-vdec.c             |  110 ++
 drivers/clk/mediatek/clk-mt6895-venc.c             |   80 ++
 drivers/clk/mediatek/clk-mt6895-vlpckgen.c         |  189 +++
 drivers/clk/mediatek/clk-mux.c                     |   35 +
 drivers/clk/mediatek/clk-mux.h                     |   34 +
 drivers/clk/mediatek/clk-pll.c                     |  101 +-
 drivers/clk/mediatek/clk-pll.h                     |   26 +-
 drivers/clk/mediatek/clk-pllfh.c                   |    2 +-
 include/dt-bindings/clock/mediatek,mt6895-clock.h  |  627 ++++++++++
 include/dt-bindings/reset/mediatek,mt6895-resets.h |   20 +
 28 files changed, 4264 insertions(+), 4 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261109-clk-mt6895-36a07d22b690

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>


