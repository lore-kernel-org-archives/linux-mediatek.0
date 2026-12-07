Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EE6606A32D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 21:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1+wBe1ct;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2lAtJUt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=; b=1+wBe1ct4MHPbI
	+sQRXZGjXkEHOITzGFHmA6Yfjn4meDxUZPkeEHONo5QqkFHC2R/jvY/wKyAnDzzhARPQPTVGDhxPM
	Dxoplmtb7mxa4DDqVwUifC4GgboJsCWCtZYH0Q0uDUiBYGF1qkVrGmlq+dWJf1TMQKtGRd1LuH8Aq
	NE0JN6chCeeeAY1eT2SbLEb+Byp5bzomQOuYknybKfEua8m0MNQRFMlwJ3Dsshlvj0elKAnE7DgjI
	KBnzj3aa8Ftuh7DC7vLG+hF0AmdUXQ1uYO43p9IHQ2fA2mvaF25cQPSfYWZUUm4eBRBVkgcVd+31O
	TaVSo8oM7ma6eUJmSN8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagHR-00000007SaL-1DHv;
	Mon, 07 Dec 2026 21:29:53 +0000
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagHI-00000007SWC-3Ryi
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 21:29:50 +0000
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b4d6981c67so942937b3.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 13:29:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678983; cv=none;
        d=google.com; s=arc-20260327;
        b=Y5xRLIHL3naM+Do9WxAcBqF8bJfliXxZmR7CggzisxKWyy+SXq3TU3jyPGYLPvW9cq
         ijIDa811DFsOK04m6XEEd3lD4ZcV6/TznK+5ysZfxXDrUS6BZJxezRim+NFKmOivr4iJ
         8h12dslGLe+lYLJrs8gU1bFHUqbWyujJ9yN47m7klyN8lKVdsEHRanr2rB/oNHMRWYLo
         ungqgC9mUDUeqUb3v/0mf/Mf4HEWFp0e5hyDXLtzL30X+JLaXAkZOf3BoIGIw72JDVKL
         st7R5eBJlay0EXWS1j7nLNgEmRzHHp6OGmSgu2sdUxsoA9RNyADnXMl3X0d6IawW3gAC
         UUIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        fh=/QQruLvONjf1ipduOXD8menR8ZW9CmZ4btni+jU2v58=;
        b=FprtOc/HxEMuDYMnGkHGn64H/3Rw5EOLoQjVwB2HE5WCbIHodYstIH3Gh9PWAXKlUV
         7UBWvhUzrHf5YHJKu3uEFi8NXoUsXVeaC3ZBnFYwFpvrF9se3zonXktbIrrAh5+zSgmU
         ktV2DLKZRMfZXb5XTyb4A4JiixaNdAgXxXJvKrROzYgeyMYlMu9o1LA2rAP/VJ2R5/XE
         laSmsW/CYT9pavSeyU4zjW2jzzwFbbfn2uSzmlVhuiiAN85UkKLBL1zeJIYupMJ4xDup
         7GmmHmxKKZyJHB1UQk4giAak3+NoB/NHIBm14DGWih119wUiOuPKoA4oDmlgQhqGAe1i
         4uhw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678983; x=1797283783; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        b=S2lAtJUtWwA7TE3SPs9xevnQLhbvzRTT1MGbo2xwNzMM9uITB2VPSb+m56VvObcjOw
         30N/Qu05kSZ/7Zwi4Pa3umsoqJrDg/O+VyMP1AEmXVsptrjR40TFJZpVeMwqI6atuqKH
         gwHV+1G9fPBeUhWzykwNOLArPF6GcvcSxQHt/pEEKA/TYejnqJAFq1mmNfURF3CU00k0
         wo0vxg7OcjaC5VRYirHng+eiq8Bs9AnvZJ8aQ40H2qttVYDbZVJ75DLJv0dShEFa8QKL
         55YbfJWTDcJClsLItDTCoGVDSqMJ+lkY4R7an1pOPrS+UBKWPpO65W2G4lWStGyPmz4L
         egYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678983; x=1797283783;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        b=x+11cupYXWBCxve6wP2tNNk1GTt5s86rzl6b5ZYN8LU5GQt3seBR5SW1wA8H3MW3E5
         TNmc2bpkq/mK5AnAaXQFge4XF/rdLdOlS0KjD9Ud5XFBiPCpMCzsqrLUhmxB/Tjrc/fV
         dkGMuHyJ1/XuIByU46yuCUMZJ7iNKKmkAzgJi3QIDY0c/sazmYjvj0OLdULscyUHsfq0
         8yyP/JOLID6qjG3m1DC/kJg5KOYGvqDnh5lSUNX0aD7D9/08GwNgAh1wT5iuxilwpS1W
         za0oTT7og0gGkgI/x5p+DgQ5BwoMKGSgseNyI+HVUttD4a/0B0sOYlLEpA2uaEpW4K3X
         v0LA==
X-Forwarded-Encrypted: i=1; AL+hErGMl8nAqQPzXjtqm6E/ct5OyHVrHEBMs8jeE0vrob+/4BOM/4g1Z49E/FQaFReXBAHQ8iVZQAzpgG/aJ1iIew==@lists.infradead.org
X-Gm-Message-State: AB4q+uHQyGH0NnemtaxgTVf8+9ekNENWkKNbNCYC5Ym+hiHfL35Bfxf5
	BiDcNNMzv9pqR6e++Sw5LHmzgDmMcC97r315taVDgg7VfEnV9TZhyCWe4+PaoURGHIyOat0LspL
	62bPj8NxcQc3LnUP5oPoRgVmZdiGGxMWTU35H0XFfkSVi
X-Gm-Gg: AZFdTZeVownN7AVu9seuqefy3StL+upmj4SxSKwKZgtYyeN6F6DsVEIove9yWY/LlQo
	IKbmFx5pj1ZicIUQDDKtK0QcPbzK1ywGUnD9ACeFnYKYKyUTdAaXyi38LbL/4DSLkOS2aUi8+dM
	DjLEXdVlohMa2jfmjBJoRn2DPwSi1ilKrZxwvr+vavXkjqMq2OPa+fWGTom6Ac3W8XHLYGP5V1A
	Vl1TQsSQ/7ENCNZz/oTFFK9rVVzG1CkHa/J6KyTlGYfLdpJu0uukRIFht6xxbsmmTxRqzconkRK
	FUdA9n+uP87YtCDPQQRYMOQUo6BbCvrnIfRAAPGuvE7yXxp/3f3rRcWwkuNezxvvAXE1iyBkViu
	osN4+pZhKpLD+SvQnFomba6x/tA+HlWHdWJmZoJyCjzXbzRhIoG4lulApjmUMBM5J6UQeNE3fzZ
	X/ojI4P+qzkksaN0Q6dLDOu3FwdKaMnTas50F/toEUSpqH4ywLHnOTKThkT/8=
X-Received: by 2002:a05:690c:740a:b0:8b5:e22e:49ef with SMTP id
 00721157ae682-8b659dc8f69mr56755967b3.5.1796678983382; Mon, 07 Dec 2026
 13:29:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207020345.22917-1-chris.lu@mediatek.com>
In-Reply-To: <20261207020345.22917-1-chris.lu@mediatek.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 16:29:31 -0500
X-Gm-Features: Aa3M54ryU0-vIO6D0QFSTEt8NXDrusfClR2hoI3eJlcQGJBcf68KL5xQQUM_Mpg
Message-ID: <CABBYNZJTZeFoud7mRU3As51XiGwSwdCafkVzENbxpZRR5hweTg@mail.gmail.com>
Subject: Re: [PATCH RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for
 MediaTek MT7928
To: Chris Lu <chris.lu@mediatek.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg <johan.hedberg@gmail.com>, 
	Hao Qin <hao.qin@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Will Lee <will-cy.Lee@mediatek.com>, SS Wu <ss.wu@mediatek.com>, 
	linux-bluetooth <linux-bluetooth@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	linux-mediatek <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_132944_878879_12B61DAD 
X-CRM114-Status: GOOD (  14.33  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Sun, Dec 6, 2026 at 9:03=E2=80=AFPM Chris Lu <chris.lu@mediatek.com> wro=
te:
>
> Add the USB device ID of the MediaTek MT7928 Bluetooth controller.
> MT7928 is the marketing name of the chip, which identifies itself as
> MT7935 (chip ID 0x7935) in hardware.
>
> The hardware ID of the Bluetooth interface is:
>
> USB\VID_0E8D&PID_E028&MI_00

We normally require the contents of /sys/kernel/debug/usb/devices to
attest that the hardware exists.

>
> Signed-off-by: Chris Lu <chris.lu@mediatek.com>
> ---
>  drivers/bluetooth/btusb_main.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index 7d510c399ec3..349a41b8a48f 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -850,6 +850,10 @@ static const struct usb_device_id quirks_table[] =3D=
 {
>         { USB_DEVICE(0x2c7c, 0x7009), .driver_info =3D BTUSB_MEDIATEK |
>                                                      BTUSB_WIDEBAND_SPEEC=
H },
>
> +       /* MediaTek MT7928 (MT7935) Bluetooth devices */
> +       { USB_DEVICE(0x0e8d, 0xe028), .driver_info =3D BTUSB_MEDIATEK |
> +                                                    BTUSB_WIDEBAND_SPEEC=
H },
> +
>         /* Additional Realtek 8723AE Bluetooth devices */
>         { USB_DEVICE(0x0930, 0x021d), .driver_info =3D BTUSB_REALTEK },
>         { USB_DEVICE(0x13d3, 0x3394), .driver_info =3D BTUSB_REALTEK },
> --
> 2.45.2
>


--=20
Luiz Augusto von Dentz

