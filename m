Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB71606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 21:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vf8aDMb+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn+4/0Hr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mCsNO/6RV0NTti8DC5f0qsZl12Vy7xR1BdwCSAXcSbw=; b=Vf8aDMb+uuiIbuz7p8cSGIbKI3
	ptNFvsjlkkQpDNmJ5oEGHs4qWUhfqnTViiU3tVuctWSYM9u2n0ObyDUqf0rLrrIcegkIXrBuPkJgl
	qYI2PLsT8oOLd55EV/DOrinTxrrtuAZg01XARwuj23u7Tmn1zGb1L+d1pQRoVgoZdVPytk3u6OePl
	Tz2HXo02PkTtRCUjkohtVSSV4wj5eCkDlPb+Am0DBWxxZ2WXjfq+YtOxY2haaNuSWbLmShZ6uRazf
	bP0FwLC4VvtgRP0qaUBmY9Omc2mluDG3vCoiw4ixeOsQBfBHHVg2I0FyX2GLwYHfNQgKtdsbSyw6G
	cildy0Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIh1-00000000Py0-0Rlu;
	Thu, 17 Dec 2026 21:07:15 +0000
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIgx-00000000Pxc-2Tso
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 21:07:12 +0000
Received: by mail-yx1-xb12d.google.com with SMTP id 956f58d0204a3-68093fbb824so1061921d50.3
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 13:07:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541630; cv=none;
        d=google.com; s=arc-20260327;
        b=fUM1oGG9iuK/FOeh0eOaiMGmfN/GnhENb6pb2/qeREdK1pvWwqn7/FkBZW1zVVzsr2
         HxJxdBd8/Z8FjHqZQ8pCKXfJv2hy+Iti61MG5hPJ5rbBkinN6cZdkeZ6XXe1L+ofPOGM
         RElumcul84uhumk70QkOvHdda4DX4SjnM57c2ttKY6//nre+pOCxtSnY2qaHl1KYAJFE
         PhqtQJVecUSw8k8BR53ZFNVN9fbwoL+rguisvkPeEMalUDV79MeEXwjZ8JyOP0rwDYte
         0wR+f4YBzZJzrvvMSqrflaOhQqUiixPcyoxLTey8n0oKU0Q+j7Xb+bVW+7k6MBPC46z/
         Xfvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=mCsNO/6RV0NTti8DC5f0qsZl12Vy7xR1BdwCSAXcSbw=;
        fh=kHkTzWUuWYsIVUnf9VRzDqyxQiVrYqjy3gOkQoDkYg4=;
        b=rdOuVrvqmzJBbrMLGdLBM6taoIiO15puBsCeEaTrOtZgNjZSh1kkSMbcKpMMdK3u3y
         Vp42hErrKGE0dhWkKWGQEUvJO8+lvtRVtNg2SzLQopUS2CsKcL/nUUxSp56Y7JKdSXG6
         lcK3uu7qz3kW0DITvbgeZSGOdP8xrOHRS70y70zL4BZ9Ec72gkF6PVQoMU9i9Qp4zO7H
         3DjFFpYpg1r6CqxWqlIJG2Af4nUYAb+Xk5mqXSj13AHCn1UgZrGR87eSYbadd0xPxq4F
         rRqLDH0X7t0b3THL68yP9DiIHVT7A3EN/FUzj7bPsXm0D7LP+rdsZx8xTDdovm/TXqwl
         CnLQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541630; x=1798146430; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mCsNO/6RV0NTti8DC5f0qsZl12Vy7xR1BdwCSAXcSbw=;
        b=wn+4/0Hr949XdSAYE5zGZY/eGWYVQOK7yn5CHbrGbTZ9KmbHk3ESRXK2dhx6IP2z0N
         7S5AIhRGO2G7Exj1Wsj+XXk6Xm79vZwkFM7rwedtOWh6ApE6PfkHuXzIVk9OtfLpnGiQ
         McO/vokKUXLC4TXBW93fO+gBLwXa0/+OjjCv3Ws/lMtpy/7vu7Zu3XgGhIkoiE+VWRxz
         M44vY951VLFa1o9CxTZrTTAfW6oBVwrUILRAIQI5jAD5js23vum+MH/vXe0wzhEGJmkF
         z9n42pqIZeBvPjivj2kAWz+xa7P1bZM/acBu0TPeyFM0pvEIvLxEGm5AnGi/AxXD3Vmo
         AeWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541630; x=1798146430;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mCsNO/6RV0NTti8DC5f0qsZl12Vy7xR1BdwCSAXcSbw=;
        b=xa93RAJrqr3OEbBB156Fy6DstcD/EGKTaw1k9hNPOGQa6Ipl4M1ny6oLfYgT/sMSEK
         GL3AEmsi1eXuUXKE+NoORTbZnlsGUv7WbqjVAzySZC3wYnmEVZKU79wcNXXEASyyPUiU
         6tNQGk25MuwJr1bce2tr9AtalUr6HwngcoBBL37GF9YHgoYEPr6rO0FT6/UazuRE2Sg1
         UK7nnUsPwtQa0RyELOtMnT0jzi9MFADLqonpWqEBCTuxrgGq/Vvaz94XniERkqCyQHcl
         jahWA6yo8nMdK6VRKugbQaTcbESF7q5l/+I0I0cx4DDOzky0MqxeIWsv75BaZ5N8RkKf
         MSWA==
X-Forwarded-Encrypted: i=1; AL+hErGY9UGeEd0Ac+jLtRstvPMmSVphYpQ/VGkbe8GW1H4tsV4Jjl6Jf0JeQ2j/WG2Ko0WwdM0mKkPPB65ygycqVA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEtXM+q6HjNOuffMxzunq6Ws9oCjtuahOlUFQKwchglU3OFyE1q
	7LahMZUHcKceovKPwqbW5woXTg3LX4K2Edo9Ngwfd93QmPyFRXsQmZLSl6clIS4oc8iomWOqMOP
	I5gsivIaHVxHr0ZpxidkD+a8dwaeKJGSroRRTzxY=
X-Gm-Gg: AZFdTZekgkxGSIBkQtQBkQpP4QL6biIkPfafYwwoiZhAIiG9AR1itvrCWI9gZK1EsZU
	FJXSPlAG4g9HqhaLnCAOi2rNbW+9W0DnW5lV+3H/sbB/BPeec26rqSQjKbuWk7JYqm8nZ0TYElV
	ZEN0FQ4GELTIjen6W4lnJQC56rH7KYMqjWamfaTTVj25raqOmPd+6AVyK3vv3HZ/C7xaoOu7ysH
	5otvKg7rWMA7FmE6UKCXSww6hxYtRg43ETFCVhB5ppgVjXqJlpVJ4rjQEAsgdLGvvmOCVFQ/3yB
	S46M7i1JBb5/XPdOwpGUFv1fG4Sd3IiKKm2p0ZFXsSCb2lm8nceO1d6x/oIRf7VeXD2dM/R4HS/
	MOtJJymFB4qtKCiX07GMjENtkxYuyOULBPtvNcbNeg3LGy78wRORaADfMYbxrMbUe0TdtKbNfSt
	h9067G8cmI7ZuYxsY=
X-Received: by 2002:a05:690e:47a1:20b0:680:4714:d851 with SMTP id
 956f58d0204a3-680bd5aa7c9mr801497d50.23.1797541630148; Thu, 17 Dec 2026
 13:07:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?S=C3=B3crates_Medina?= <socrates.medina@gmail.com>
Date: Thu, 17 Dec 2026 16:06:59 -0500
X-Gm-Features: Aa3M54rk5OkaXA0-0RZxhq1PTiL5gcGDPh4C8KQfbIAEgrG06c5fpabvEJlbDfw
Message-ID: <CAFq=iARevBoVTfXy9ce_zG_oOSVuRPkjjPC=jR6tc5b5KtVQSA@mail.gmail.com>
Subject: [BUG RESEND] wifi: mt76: mt7925e: MT7927 firmware hangs on scan while
 connected (SCAN-FAILED -110, MCU timeout, chip reset)
To: linux-wireless@vger.kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com, 
	shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_130711_692733_317012C6 
X-CRM114-Status: UNSURE (   7.63  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I'm seeing a reproducible firmware hang on an MT7927 (mt7925e driver)
when a scan is requested while the card is connected. The MCU stops
responding, the driver reloads the firmware, and the connection drops.
Sometimes it recovers by itself; sometimes WiFi stays "connected" but
passes no traffic until NetworkManager is restarted.

Hardware / software
- Card: MediaTek MT7927 (PCI 14c3:7927, subsystem Foxconn 105b:e124),
onboard on ASUS ROG STRIX X870E-E GAMING WIFI (AMD Ryzen 7 9800X3D)
- Kernel: 7.3.9-2-cachyos (CachyOS, Arch-based)
- linux-firmware-mediatek: 20261124
- Firmware: WIFI_MT6639_PATCH_MCU_2_1_hdr.bin, HW/SW Version
0x8a108a10, Build Time 20260414133750a; WM Firmware Version
____000000, Build Time 20260414134255
- Driver prints at init: "MT7927 raw CHIPID=3D0x0000, forcing
chip=3D0x7927", "ASIC revision: 0000"
- AP: TP-Link Archer AX6000 (802.11ax), 5 GHz, regulatory domain US.
During the observations below the AP was in WPA/WPA2-Personal mixed
mode; it is now WPA2-Personal (AES only), with no change in behaviour
so far.
- NetworkManager + wpa_supplicant, KDE Plasma 6.8

Trigger
The hang happens shortly after desktop login, when the KDE network
applet requests a scan while wlan0 is already associated. Log from one
occurrence (login at 08:01:27):

  08:01:28 wpa_supplicant: wlan0: CTRL-EVENT-SCAN-FAILED ret=3D-110
  08:01:28 kernel: mt7925e 0000:0b:00.0: Message 00020016 (seq 1) timeout
  08:01:28 kernel: mt7925 txwi_free: fallback sta=3D00:31:92:f6:53:ce wcid_=
idx=3D1
  08:01:28 kernel: mt7925e 0000:0b:00.0: Loading firmware patch:
mediatek/mt7927/WIFI_MT6639_PATCH_MCU_2_1_hdr.bin

On other occurrences the sequence continues with:

  kernel: wlan0: Driver requested disconnection from AP 00:31:92:f6:53:ce
  kernel: mt7925 txfree: wcid_idx=3D1 sta=3DNULL wcid_sta=3D-1   (repeated =
many times)
  wpa_supplicant: wlan0: CTRL-EVENT-DISCONNECTED
bssid=3D00:31:92:f6:53:ce reason=3D3 locally_generated=3D1

Before any workaround, this happened 1-4 times within the first few
minutes after every boot, and then the link was mostly stable.

What I tried
- mt7925e disable_aspm=3D1: no improvement (4 disconnects / 4 firmware
loads within 3 minutes of boot)
- mt7925_common disable_clc=3D1: fewer drops (about 1 per boot), but not go=
ne
- NetworkManager wifi.powersave =3D 2 (power save off)
- Locking the connection to the AP's BSSID (802-11-wireless.bssid),
which avoids background/roaming scans while associated: with this,
there were 0 disconnects, 0 SCAN-FAILED and only the initial firmware
load, consistently over 4 boots (previously every boot showed 1-4
drops).

This points to the firmware not handling a scan command while associated.

Separate observation, in case it's related: WoWLAN (magic packet) is
advertised by the driver but does not work. After resume from S3
(deep), the MCU times out ("Message 00020008 (seq 3/4) timeout"), the
firmware is reloaded and the station entry is lost (txfree ...
sta=3DNULL).

I'm happy to test patches, newer firmware, or provide full dmesg/journal ou=
tput.

Thanks,
S=C3=B3crates Medina

