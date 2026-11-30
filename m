Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F66606A6A1
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 09:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=48+A2fUC;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WN87dl+J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=; b=48+A2fUCGtT5Z+
	FF2zx1spyKvig1q81E+vhzMawUnwDjsTTNN/wdTIeNcxZlByezgfuT6VkcJg2xYTN+ij0Z/X0J5sC
	im8EBSa+Ov87KCGVbyynOFKzTv7Y3d1x7RMTVRsfWNJ+ccqOceNTztSqn38PLG3uzjTH9HqXWNqlP
	U3a+s6l/ApVkreOLupcztOOqCgKimoKjrNn6zLviNRFyRQZkbH0xskoYS5vjtFdVgnS8Icxu33kSR
	V8AJ6Sc0hTAtI9cKG+mGlMCuOZ+GZM1JBiCOzMQdM8tVP2sMjh509hVlmtgJkw+67ofHwvWiDYzzi
	d0h7RhO8dDYCHFirKJxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxYP-00000003urY-1jtR;
	Mon, 30 Nov 2026 09:20:09 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxYM-00000003uqQ-1FBj
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 09:20:07 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b502b9b702so116637447b3.3
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 01:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796030405; cv=none;
        d=google.com; s=arc-20260327;
        b=AZbtoWjL2kO0WRoRkVHINI5rPT7f+9hdtGt2fBnzLQC5acY6pEo0GULKMNF+HOY5XM
         f++UL0z1pXVSqIggWlDBcjxfEor+O6H3WdVSjkcAJbsnq7sSUiBdMnwMx+paAbjdvxE2
         e7Fosbl7s0Aib9VCKZ41hbgXr8/ueP0R1ObkYhTQskrRIjEBVxsQSffFLeKY3qvHK4MY
         +vKpxtBoIMnxhoy/NCb/IzoVkUUkKuSpY+RHy67TUo69VKDs6FOzDg5RYFKz+iZRx1ua
         Dy0r2OogAxc5Rnph2A0kgRF75i9LTds37Ry+7LdnuCRAP/Kz1JZMy82LmDW8Zl8OS/e3
         J6rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        fh=88XUU1KocmHizZ+k6lFqniOv4bU/4PaR6oXJWCgJK7A=;
        b=ip/pqPcYx0f3JY1KlVQGzcU8kBO81Qc2fDe2foez9W5bQD2BukBkdNJMm3ZDx2WP/y
         Q8WoLlguEkpYebrWVPZ4GPNq4mFhdbOB/DCDkjTujANX8X33iOP3MeS20TqgeRZFxORn
         Hd/6oPas++Iy/+puBK4hUZJKz3L7Odpho5BWzP96Vy8lG4lfviC3bDKuk1eKvqgBH8Ro
         CyAW3qg/xidY6OTwGMsvPhpBHj9cCIcQQBhGGPQta4qWWSip8+GRdvqKLf9PwnYuH5ES
         oMqt57mPSROPKk3xSnJeYvIZzo8894ZMD5TvezYOrR7e9anLpyZgTllPXmmVKWDLtK1J
         eoQw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796030405; x=1796635205; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        b=WN87dl+JjP3eOAyzI7FPa+DXAEjPCblI20+WfP7fb1azJJNVobobKb8/edxIJthCY7
         Vo+u0b/83wMibUtEzQH1aK4XlhN/JHKk58bm4F8KuzfyT6I+oKW8BpDNSyocxB93Qnt1
         DIgTIh9lA2cFGwCcnniTfPxodX/Q8LBscy5DA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030405; x=1796635205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        b=HrUoWTwcavs/ZZl588290Ycs/B4+DgbAISzr7fpLAXDpBjshuj1tm3EHYaP4VmhGEs
         dGVnM80Z/bAQbvWukRmBkuCs5hunp7oSU1YIlGCxvUQIP7WksVZvdc7adhkTtv0RWo8g
         jSrEtOvmRTSOogGN5H5+f9sBWCYut5naco7+5nRaPq7u6WDXjfITxptgJCky2YSGdul+
         WctmoiRqYmllBlnjx9EoohFvW3DQpseECUtuICCaeoH1iIPGqrQ1MFCB0Ns0Ox4ecFHe
         BTND0pxFD9ruemZ1JSCr6Fc4NzOqo15zAUbtWXtZrimTV0hmyJNqOh3sTB9+jNMxw5P0
         jvZw==
X-Gm-Message-State: APuU4Z/WxS1oIP1hqcyfOZKsnBXm62Q4B+9zPGbD47zwKohi9nGJjW26
	Zo7ttcBPVv27EbKP6gOSBeuuHXDvHWQaqofoV/DTvorfQNPmNPFPGwjmek34g/0QK7vQRPM0Duz
	GSIirOF06xTsBzKgdfZVP+72AXoJQ63IrAsT04x3F
X-Gm-Gg: AZFdTZfGPQwm0lDA7NIeMTPnY16KgOAxyZkjwuyVgaT1t3a7tEn2XN08NEWxPksTlpU
	dYTJo2T4rlr+KEcU7pz3HqzEi4oB6GI6E0tBsNeOxDopwWxLbRv8COu/X9W7voOMx5xhjS5bMOL
	uHSlodcd+//5xWGAeb17wHUNfAjdLX0ciFac43Z5L3VVcDdALZTQ5sYXfikc6G14LPFaGsJE52z
	kn1p58NBUTp9fBbhZnYofF/37xcosHrlvlVRmnoSHbEejONTnDxD7SuUC040D8U7p/DMRPNo4wx
	n/XQnI6fppv+b110S1nmOI/vBvOm56jWAR6w2Tym2XDXjtIq0P/Q2MVt5IdT/LS87le5JznNqW8
	O3Ki8VYx2eSLvHEJl+e6EP70MKFLqua+8RmK05eohD+WA9VmyEAgCkA1K53ReYaxPt+M=
X-Received: by 2002:a05:690c:6b13:b0:8b4:fae5:191 with SMTP id
 00721157ae682-8b5204f1269mr117346607b3.56.1796030404848; Mon, 30 Nov 2026
 01:20:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119035113.4046607-1-wenst@chromium.org>
In-Reply-To: <20261119035113.4046607-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Mon, 30 Nov 2026 17:19:53 +0800
X-Gm-Features: Aa3M54qRFszc3NOm6sKoeevfYgJQchZcsvoOb-1Z7Fr4FYxXMRtceJwUAtrc4vE
Message-ID: <CAGXv+5Ev6fRMzYLwUULT__jih5kMDmn7yndj26PODyZo826s3Q@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: mediatek: mt8173-elm: Clean up unused
 MT6397 regulators
To: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_012006_380408_A57BE95E 
X-CRM114-Status: GOOD (  21.74  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Nov 19, 2026 at 11:51=E2=80=AFAM Chen-Yu Tsai <wenst@chromium.org> =
wrote:
>
> Several MT6397 (MT6391) PMIC regulator nodes in mt8173-elm.dtsi are
> not actually used on either Elm or Hana according to the board
> schematics. They may have been copied from the EVB dts.
>
> - buck_vgpu: Output pins are unconnected; GPU power is supplied by an
>   external DA9212 buck regulator instead.
> - ldo_va28: Only connected to a decoupling capacitor for the PMIC's
>   internal audio codec and fuel gauge ADC blocks, both of which are
>   unused as both boards use an external ALC5650 codec and EC-managed
>   smart battery.
> - ldo_vgp4: Only routed to a test point on Elm and an unpopulated
>   resistor on Hana.
> - ldo_vibr: Output pins are unconnected.
>
> Keep these regulator nodes in place so that the regulator core still
> considers them constrained and can disable any unused rails left on at
> power-up (such as ldo_va28), but drop all their properties and unused
> labels. This is meant to preserve prior behavior.
>
> Checking the regulator nodes against the schematics, drafting the change
> and reviewing it were done by an agent. Manually tested on a Hana
> (Telesu) device.
>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collab=
ora.com>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> Changes since v1:
> - Rebased (so "arm64: dts: mediatek: mt8173-elm-hana: Unmark trackpad
>   supply as always-on" is not applied)

A reminder to take this patch so it lands with the other cleanups already
merged.

>  arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi | 26 ++++++--------------
>  1 file changed, 8 insertions(+), 18 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi b/arch/arm64/bo=
ot/dts/mediatek/mt8173-elm.dtsi
> index 1b8f1b6fd788..ac5e9e387294 100644
> --- a/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi
> +++ b/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi
> @@ -988,12 +988,8 @@ mt6397_vcore_reg: buck_vcore {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_vgpu_reg: buck_vgpu {
> -                               regulator-name =3D "vgpu";
> -                               regulator-min-microvolt =3D < 700000>;
> -                               regulator-max-microvolt =3D <1350000>;
> -                               regulator-ramp-delay =3D <12500>;
> -                               regulator-enable-ramp-delay =3D <115>;
> +                       buck_vgpu {
> +                               /* unused */
>                         };
>
>                         mt6397_vdrm_reg: buck_vdrm {
> @@ -1017,8 +1013,8 @@ mt6397_vtcxo_reg: ldo_vtcxo {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_va28_reg: ldo_va28 {
> -                               regulator-name =3D "va28";
> +                       ldo_va28 {
> +                               /* unused */
>                         };
>
>                         mt6397_vcama_reg: ldo_vcama {
> @@ -1079,11 +1075,8 @@ mt6397_vgp3_reg: ldo_vgp3 {
>                                 regulator-enable-ramp-delay =3D <218>;
>                         };
>
> -                       mt6397_vgp4_reg: ldo_vgp4 {
> -                               regulator-name =3D "vgp4";
> -                               regulator-min-microvolt =3D <1200000>;
> -                               regulator-max-microvolt =3D <3300000>;
> -                               regulator-enable-ramp-delay =3D <218>;
> +                       ldo_vgp4 {
> +                               /* unused */
>                         };
>
>                         mt6397_vgp5_reg: ldo_vgp5 {
> @@ -1101,11 +1094,8 @@ mt6397_vgp6_reg: ldo_vgp6 {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_vibr_reg: ldo_vibr {
> -                               regulator-name =3D "vibr";
> -                               regulator-min-microvolt =3D <1300000>;
> -                               regulator-max-microvolt =3D <3300000>;
> -                               regulator-enable-ramp-delay =3D <218>;
> +                       ldo_vibr {
> +                               /* unused */
>                         };
>                 };
>
> --
> 2.56.1.708.g77570a6a1d-goog
>

