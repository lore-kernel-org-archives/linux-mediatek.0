Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55122606A338
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 23:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GbYHTvdN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSV3HKEb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=; b=GbYHTvdNs9lSYM8XkqupO1lHgN
	/4f17oRRInFIFcNkh6whzeH1bKUVetqAAwkBAd2Ba5BfFj10MAeyYT8v7/vpr4XSyF7d4jFp3GgoA
	V59OG87o6vWKhC9gtKxR159RVfUUnFGjdPuhMh6QJEY5F4UUW2+DCbD66Pr3jot2mTcRsYVUibnWr
	G9DveN6E5x2jJqZC7tgmnw2oNPDen6STY4yZQWTXoO3im0dccYXGgu6QKm7MnPOnd4Gopgvr6ciKT
	TvukjW/bd0XEX6OMkTALwl20OdqaGVgOuShAXve/VUAhTtNUNfVsPXPp5l7M3INfAcOy3uC9K5cqI
	TbUjneow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiTD-00000007m3r-0KjT;
	Mon, 07 Dec 2026 23:50:11 +0000
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiTA-00000007m2m-2tSL
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 23:50:09 +0000
Received: by mail-oo1-xc2f.google.com with SMTP id 006d021491bc7-71b30ed75a1so2197186eaf.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 15:50:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687408; cv=none;
        d=google.com; s=arc-20260327;
        b=HMDYorRyw0dKoM8KpxknFZH9yjEvl8fkJXbk5CJm/aQM7ptCTbaEPE7u8GRbB8DiVJ
         SmuaG4fFIpcr5k+CXtTwoUehM0G/s0N98iHkbbHaIbdMzIfgJAHdd8bir31UxxVPwIkG
         8syvu1Y6C2SU2wJPswNh75ej10RWi8yxtMbSel9LIn7SDlVwl8rTyeZw77AhvPrzJPfO
         0fXv7N+zz6vw735+MeS6KqCTOR+j6pbAI0oAFQWJA4y7VJMHWm9h+xM+xCIpQeiUYEPs
         KlXhqsgpABjc+iDZoSqSqhrjSPgwdL+0eppZHj5oHGQpk1X3jrXuzbW078FKBFxPamcn
         F46w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        fh=rnMViXgZGEgWrDvc+ePCk/SdEQDBZLbDqBy1HchATdw=;
        b=a1ic+w/g75YyTAzj+vgQAQj7wwjmJqjbBXDSo8//eh8UMzD2veCtaHrZvqcm43l+18
         A79UWCq2ZZpyN7tmpVB5G/tvpaWpraR/d7kM+lvWQwfdrhV4H/2eX0iO7k/IgC/sZQn8
         EHeuca/DOvy+BySBOZtfMrjTlSZFC/PYBb1mAqqEcioTOMHR/jyuzKq5CBbEjxWfEa7z
         hIBYsuRS55aMYpenOZUcH3RlNNQzofHhxif2nsYMbsRI4IMwZSDhc8TQo5tPsItgOgZd
         Y4HCjMJ9h04BLdTuAkfKGPMpNJGmkw6jgB/0iZwka6suuH9OshJiOdno5dJtT4nkLlfV
         q9GQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687408; x=1797292208; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        b=mSV3HKEbLq14LM4ZYkRwuXS1+KMIS1X843ibqUWIMPgxoJqsgF/hmUOqPqg4cF6Q8l
         HCKEGoV5z3qatqZVDfzU5DtXizoVxNj479+p4pueki7E/AyLVckSmQBRBGu2SAU2f6Ew
         18b56k8u3eA3oJnPZOAoMxUYCSDITHiJunWI/V7TVyiFz2KNmh8IpnT4X+UDX1WZ3t1V
         NzIQKBRGPVPWjU3IbdDXuCqBGm4d+Y4v/ETM79cD3ZOkY8XSSr2LGX9cuvvI715QqP6I
         YjYcGwSOO1FvbNWwau1h+/0pDcHiKeDEYQMdRta4oBo+qx9CW5W4L2zxGTShDNQp83S9
         ZBRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687408; x=1797292208;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        b=YZb/q/Wqrqt4hIQzVTNRNx+hWIfO6gYPVWeHxnDMXByuXYhjl4czBXa5aquAOBWHmO
         qj+IDcwDZ1iGMhel3vhnl4LKyNYk3o2O3hwePKCrE9QW+s22ND2fo90cNI/pjUed05x7
         fB8j9tuw54g5fz0U02zUK5YmJRbfyCc00zCDCR21AwqPxY5sGdHQpiypAFJQHrxEdAiS
         xDlY4rrHL0ajWduUPfIxpefaGgKqHJiZAlzZzoLH1DrbSU8LitpOKEmZ6ZxmeER3eDEd
         zMo+hEyY4qhHWnd31JRpovNj3njSGl/4lt+79rqOF/4twsLcCVQCPbxlpn5SF5PBdTi4
         oGgg==
X-Gm-Message-State: APuU4Z+rfzKr/oR0kNvM9Vup/IZxgzU87iXKg46V8LqarqltohR99T28
	WDNapXiIY8YM7AkyXPhEJPpIAWKVJq5x1YcuarASWLeVMKB5Tjumdek1CQBRvRiswyGdaXDDcJk
	230Ok47nCpYAJf4CTPYmcMlw2iWIHnHG/yk+X7ryL5DY=
X-Gm-Gg: AZFdTZebEOcrqemTsy4luvFnHWwOFbzmvggjHkAsntyHl747lRhmoIe4IFDudMIgeYF
	14ToK7vR0ulxpvfSspa6aJokNtZzh+YPdAi8Bhj2UqJ36Ak7+6tnUs/HNpLCWOxlSTapGllwSo/
	CTs2MjaP3vGerZn+UXAzInOV1+X3jRSwSCIiLETzx1oNiwA2RxqeIX9MAJShb+y8eoFw8Or2poL
	Vs3z307MPGYMeCjbFugU5NdptoElDj1GIQ7aQ0HYG/FD0QHA6S1PCyOURgX5/UCECcPVPb5vu5C
	M4DhQakrp6swX2o5HrQhBs4SOFfAuq+YaZJUuyxuzaPwILKt98GGegfpzRWR2e/N6PB4yliGo3U
	3mSfSoroW/P6I5NL0P1evRqy2jA5P99JXCko=
X-Received: by 2002:a05:6820:3416:20b0:71b:8345:c243 with SMTP id
 006d021491bc7-71bf2087e8bmr6425853eaf.41.1796687407591; Mon, 07 Dec 2026
 15:50:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: David Stringfellow <macg4dave@gmail.com>
Date: Mon, 7 Dec 2026 23:50:08 +0000
X-Gm-Features: Aa3M54qm1xdYMkA1LIeRxyeiIMRfjm04lGwKUIzEDozKWfXTXJZb2k02H3eAShs
Message-ID: <CAHgqfrUmoWBOMgo_V4mcDp7regeq=C7CWej-oDBcmzvpjN_pEA@mail.gmail.com>
Subject: [BUG] soc: mediatek: MT8186 SVS probe fails due to thermal-zone name mismatch
To: linux-mediatek@lists.infradead.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_155008_733527_7855B5CB 
X-CRM114-Status: UNSURE (   6.55  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

While testing TillyOS (Debian-based) on a Lenovo Magneton Chromebook
with an MT8186 SoC and Linux 7.3.4, we found that the stock mtk-svs
driver fails to probe with -ENODEV during thermal-zone lookup.

The driver constructs thermal-zone names by appending "-thermal" to
cpu-big, cpu-little and cci. The MT8186 device tree uses numbered CPU
thermal zones (cpu-big0-thermal, cpu-big1-thermal, etc.) and does not
define a CCI thermal zone.

Our downstream workaround maps the big bank to cpu-big0 and the
little and CCI banks to cpu-little0, following the equivalent mapping
in the ChromeOS 5.15 driver. With this change, the CPU and CCI banks
initialise on Magneton.

The downstream build also disables the GPU SVS bank due to a separate
calibration problem, which is not proposed as part of this fix. After
a clean boot with both downstream changes, 13 of 16 big-core OPPs
were reduced by a mean of 19.1 mV (as recorded in our test notes),
the GPU OPP voltages were unchanged, and a 10-minute all-core stress
test completed.

The source mismatch was also identified by inspection of upstream
commit 292ac9b693fa0ccb541abb54c60a8507507ce364. We have not
independently confirmed reproduction on a clean build of that commit.

Tracking issue:
https://github.com/macg4dave/TillyOS/issues/31

Driver:
https://github.com/torvalds/linux/blob/292ac9b693fa0ccb541abb54c60a8507507ce364/drivers/soc/mediatek/mtk-svs.c

Device tree:
https://github.com/torvalds/linux/blob/292ac9b693fa0ccb541abb54c60a8507507ce364/arch/arm64/boot/dts/mediatek/mt8186.dtsi

Downstream test notes:
https://github.com/macg4dave/TillyOS/blob/0e29cf15362bee536fdcbe3d5310f75f66d33014/docs/MAGNETON-FIRST-BOOT.md#prioritised-findings

Downstream patches:
https://github.com/macg4dave/TillyOS/tree/960f59fa/systems/chromebook_corsola/installer/overlay/usr/share/tillyos/dkms/tillyos-mtk-svs-7.3.4%2Bcpu1/patches

Would this thermal-zone mapping be appropriate for an upstream fix?
We can provide further hardware testing if needed.

Thanks,
Dave
TillyOS

