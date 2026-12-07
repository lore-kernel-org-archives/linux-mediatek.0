Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6911D606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 20:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d6rxnxfp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zhnga2aC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=; b=d6rxnxfpc2tY8H
	JoISj/Ce8n49qZRWI82hlv9fTF4XPrkVvm+Jx2UzDyYZgpAPQU9TQpGIHFV6V1o3fKm2ZnkRY8sxq
	YWEpwUpkb1naIMd1+MNxd9cW1sg6fyvNcYtpd4XQillUMC/Bp5sVe0XMmB3DoxjZTCEwSoVwVQ7ks
	Ep0eabT5jUPjdCP55ugnihcoa02wDdAo1aAk5ogaElIDKMJl26UubM+1n5uFh9FRnDe+v1jHTalZX
	8gCZmI6rCq/4ph098UIrz91H4A7j9hCHhD5SiEZv1NpIrg2flyUrKA8yI3hDPnKVbel1ICkqcg4pP
	xyCnhTbsm0G+FKWBuuoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafGv-00000007DmP-0YJc;
	Mon, 07 Dec 2026 20:25:17 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafGq-00000007DkQ-1TEE
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 20:25:15 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b5981c4834so33921607b3.2
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 12:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675111; cv=none;
        d=google.com; s=arc-20260327;
        b=QSR2Ji02Gz1PAtU+j2MLSmMUj8Wr+MuVEWFRo12Fc3CxwRaci8V18TMYwY/xSZHcRN
         QsVK/PwxsVNLfs+a8TxBZWCKCcjhGkFFdwv9c8o/U51Qp8IntsbsQ6If3vu5Wjqw6+eG
         1WjcYGTeJWn4is0K9hHP+WG7qiUK/nFPWSSRYT0dypAZB5/I+Yfzzkw0imU5eBTjLpDz
         SqSu5g9KknYxxFrxA3tWqmMgodg/ag06ls50mIkQ+svGwUdMeW7Cw6NHCxSc3Mium6+/
         hCkzcMul74uXzV1F+AdS+Hla8pVUJC2Xjg4IkicSzoMmkK79kV59WhvK8IZisUGZkFzL
         B8Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        fh=4Vx+2HcthOSw480rk1+y+5mMDc4OPrNPEAjvUi6s7Y8=;
        b=POnfh2IstSL+hKuOTdLmarHXjB5crsMMXzrymEivyiR07yubH0jZ0/Iu6dKYmD7G/E
         pz6YBvsIX84U/s2qbpBSAJxvtyGP7yFebxA+xS0b8aH9PWdXyYse1z+NnIuToUAUGxZz
         tPO4Cr4BDqpS1lt5UJIaqfImV0e9gQVT7nCsqsOpbZodlps0Cz7EJ3r1d6/dPgoJCWIJ
         AUWKW8R7drlCCjXZzb861PHgeVSK1QauqDOYY6Oayf83BRWmlIMNSbnltP0UtmIj9UIS
         bDj9iz2D+/nodGrRCPLOjYk08C7pl3Nf7Sbp1M//vSB8hCKRuZpj6e6QqU5MjsjKm4Xx
         p/9g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675111; x=1797279911; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=Zhnga2aCkIxQHNPlvr7cX95EMbqesuIaOGyc2Gyb7wCSKhkhwaFQ1A/ytJS85arUC5
         1sONKV/qGf9rLngl3j1iNRlArFz3/dnnrTwrsYEudpxqoe2HJiT5Tupvh7qaBQ6oRaXo
         ssalB6LYBTa3UvZ/z+m+lotUT/gOMBUICC/j1HTF9zUs/Mm2tgSFcG/KVbW1o/Q9VHBx
         ty872vQJuOozJXTvqnnF0mpRJcbWzYJP4/BhGB+yEeeWln/ibrNonoP2S6H1xtijCYuh
         sBeMlFeHPGGM9KY7GRpFHI2tiNv3935dAnCqGCWVAXdKOGlqY399t2RpY/5pBP+gjvbR
         XbBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675111; x=1797279911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=KJIpcaOSIjoeMv6hRPv/EZG//DiAykUcY9iAyA8IXaCn0LrpAEC1enfFBl7XMVeRLj
         K1bST6GK8ejJku5tmeIa10nTEnsTusWBIsvSsIsVcoDhMxgJ0iw8kHqBxQCu9jre60r4
         xbmspL7yoQUgZN8Fe+YjVqpzZTHSuxpcfbiC8rTXwiohrH8Fu1mhs+WX71ahaco3BrNP
         50Gf8CNKHVhPwFgPl0gwGJ+LhRIy1o5xDGijQNdnzoKF4FmgOvk+Bp+MgbI+rNjJwEAz
         Aye70aKuatzjRGT8RAGEE43GgcR4XnMgVodlOX+vAP5sca49XYPRozGyx1U0FyKQ7naD
         72DA==
X-Forwarded-Encrypted: i=1; AL+hErHSg+Vq2pO5njmb/OQe1h5N2x2XKPp+i71NIwWJxKIbSDuf1DYO3/2g2qeODKcPWmHzTg09tV4trLk4Rfz5OQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEykoWKmY5aTTLGBizXneE8LUlEh5+AnF7Q8Y3E/yH+JuPnXd3L
	FxiWy9+uSfDhbl0Zf/CgiGArMp/hBg1M/mH8IKMAc2ZfCCyAdKf4y9HlepIhBZCecr9v88UfyH2
	noZc8UXB8uHb2NkNtNA2LcI0BYloSXhQ=
X-Gm-Gg: AZFdTZcqMvYEI8nSaDuoNWYvrFWX33q7q6DLybgSPmpI3pnQLM0jh+c77z5gfaZIny3
	gDCqulI0utlts45Yr3Lf8ZZZZIbzM4qAi5++6IN6MVwB2TyrEjPTL3h8eplSnvOXjJCzEhASNxU
	/5EwZRHAZUdmxjdXMsGOz3bLxsKkCjIK71UTeVH5xj+ntnOX/FlHwczHdUh0fOepM3o76IS4/2O
	C1omvrFz0bN9xqxl/vHdgDT+WoDq5PHz8NbQbeLQBXVLeGkSsHpPeRFuxMB6iQ/fNZlXm+L0iDK
	L7fxtLvBDEx99jdRPErZKoqxwvKVgLbhfdld4NGnOMJ+lAsuoE7rzNAFmTcebdoah5ecBSjq8SK
	3Je/nahQ/59KRVrZu0/l3lPi3vN6Hy76PkZKAdFJTGnIyU2H1SbAL/YLnncuu4KaqKL5DlriquF
	0Go0/RGdQKMLd314ULCh1jihSE1oNNt6+X9uOV5zlpQ8RYyNZdui9PGKoi
X-Received: by 2002:a05:690c:6d08:b0:8b5:94b7:2c47 with SMTP id
 00721157ae682-8b660d7cb28mr52201077b3.41.1796675110907; Mon, 07 Dec 2026
 12:25:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org> <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
In-Reply-To: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:58 -0500
X-Gm-Features: Aa3M54oCXGw_XMsNmqs7nwTL9tCuGfLm37rppdwHAfFi7kauzfsly6-_667iYYM
Message-ID: <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
To: Lee Jones <lee@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Alexander Aring <alex.aring@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, 
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, Chris Lu <chris.lu@mediatek.com>, 
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, Ho-Jeong An <tedd.an@intel.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, Jukka Rissanen <jukka.rissanen@linux.intel.com>, 
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Ohad Ben-Cohen <ohad@bencohen.org>, Sean Wang <sean.wang@mediatek.com>, 
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_122514_012531_0CB6FE0E 
X-CRM114-Status: GOOD (  15.16  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

On Mon, Dec 7, 2026 at 3:24=E2=80=AFPM Luiz Augusto von Dentz
<luiz.dentz@gmail.com> wrote:
>
> Hi Lee.
>
> On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> >
> > These issues were reported by Sashiko.
> >
> > This series addresses ten critical and high issues across Bluetooth
> > 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> > driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> > reference and device teardown serialisation, Intel PCIe ring index and
> > NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> > lookup safety, and Qualcomm memdump work cancellation.
> >
> > Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> > Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> > Cc: Alexander Aring <alex.aring@gmail.com>
> > Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com=
>
> > Cc: Bartosz Golaszewski <brgl@kernel.org>
> > Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> > Cc: Chris Lu <chris.lu@mediatek.com>
> > Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> > Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> > Cc: Ho-Jeong An <tedd.an@intel.com>
> > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> > Cc: Kiran K <kiran.k@intel.com>
> > Cc: linux-arm-kernel@lists.infradead.org
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-bluetooth@vger.kernel.org
> > Cc: linux-mediatek@lists.infradead.org
> > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > Cc: Marcel Holtmann <marcel@holtmann.org>
> > Cc: Matthias Brugger <matthias.bgg@gmail.com>
> > Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> > Cc: Sean Wang <sean.wang@mediatek.com>
> > Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
> >
> > Lee Jones (10):
> >   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
> >   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
> >   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
> >   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
> >   Bluetooth: 6lowpan: Unlink devices without allocation in
> >     disconnect_devices()
> >   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
> >   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
> >   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
> >   Bluetooth: hci_bcm: Avoid dereferencing freed device in
> >     bcm_device_exists()
> >   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
> >
> >  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
> >  drivers/bluetooth/btmtkuart.c    |   3 +-
> >  drivers/bluetooth/hci_bcm.c      |  22 +++--
> >  drivers/bluetooth/hci_qca.c      |   2 +
> >  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
> >  5 files changed, 120 insertions(+), 86 deletions(-)
> >
> > --
> > 2.56.1.915.g69d5ec7298-goog
>
> Sashiko flagged 2 problem with this set:

https://sashiko.dev/#/patchset/20261207154915.2417-1-lee%40kernel.org


--=20
Luiz Augusto von Dentz

