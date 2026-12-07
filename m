Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC26606A32D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 20:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ueOPcIw7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf6Xe9kq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=; b=ueOPcIw7LTs9t6
	V/dMN6dAoOoRV1JrbuyCZAdwKE3hfG9mzGQudGobEzW98Aqfft+i1GYpIpMIgx1P6R22CiSIk6GxA
	baFPVVp95bUQlv6wghCv7n6AWg8012HwLloioZk9ojl0wqC3MXdvYP0GbkfB9NSA/TiZ+05B/7HQi
	psGUQnXjA3uHyRBt4senGTVGNdrk3xz7mkgaBdPi9w6O/X45wxYoeXvhE6KvVWcHb1rQ4O/bFvXRK
	5fGZLiJ+iaZVxU+Iib3Jv5P6rwQUr6mx22ApScgQzHlmqu6+6NphUmhLEUhVXU5/+YUomrBaH80cT
	PDRlqafB/o1UeiTd0qrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafG1-00000007DUo-06Qg;
	Mon, 07 Dec 2026 20:24:21 +0000
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafFx-00000007DTT-01au
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 20:24:19 +0000
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b0dba37a7fso27884377b3.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 12:24:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675055; cv=none;
        d=google.com; s=arc-20260327;
        b=lPPQxXv7ugONZvym2JF+oTmzCuypn0E6WhArexWlC44AAuLtGcwyPzvCZNqblS6Q4r
         4oAQ9YIzSY3m2kf/+C/c6KcnpRbnp0KDJJiduAB32hj8Vq6VwIjEuaBzQ1UjPB4R3azo
         FIqStDVX4DmoykLOG8gDlfCkYAx6zxdVjRSHy51fQnrI+w0QGoAYLfB812OuAGlfXN4n
         BduxvyrZlrFGGZRugM2uzlHWTEBQDIzmcAr6FF92NDJeT4osDoFzgyOaqzn0TvDmO+VK
         vPh8g65rAQLxhvBjAUer1itUITm6AZYbofknX439MAS9geOZAHqwepe0uGTf7FwP/O9w
         6l/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        fh=ky8L6cV63+qpG70curVCsyFYGyMHxku/+fWWpIidUVc=;
        b=m3Wdz8LF+rdGWl1lsetaBTpumdtsbgryhT3gk8kOFYifnraOh5I2SvML2loJq5XXHw
         ppomolrMATlE5QpaqpUWUbKeyIklEFD5HQknEEQNzDsmec3DJAkw/s0QgBrIPbplIeUp
         41xtEVaPN2KVmQbGMxUb3H9fspHBtWVcl7n1IF4qCDL7BRu8QVXIPm8nqpAUpreBc4sJ
         2YJ3SQTo6WEaqq63wKBUZuZTlV22aeEUbAiyx7eEa8/4/V2la6FNxKJXYOt3p3gyReM+
         7+QsUk6Vn9NX6nVA7d8amY2ruQaH2/Rjl+EgLubPw60+PZMzDzMIK6i+923MwhNQDXer
         E3pA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675055; x=1797279855; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=Vf6Xe9kqPO1LoHsXDfeQJaDBB9d9CxqHSSUeqIWzU1197OhdUUmJKDBKqCL0t9bsBC
         Ds/+SCDbiQn3r3zCuXhh2qOtVW+V+ir9oMIZD9hkyDyLx+ctAPSDtEJjnnLU1Yclw1xm
         Sft2dx+AfRAGhecpQsDkjq/JcbY7c2SMKRklX9HxG2CtbeY0AOgxAxHeRpKVCkAOqMbu
         pLs6I3DITGreV5iDUezXQLuRTXdoCWALtnUY7RuwvbfA+vxBMNXUppexyTsEItaJfJZ8
         qCc7vrLCUNdtj428O1at5KzgYk9pqFrXcqLYtXChTy2fGjv+Kpi9rcY2ypbVaxYOwmPE
         EU2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675055; x=1797279855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=S5nmeRNiv96AMlB9hXZR7U/8kASeUS3GoT3F9JP5quHsd0NyvdfWjOfCIl3wrM9rOQ
         0DYHV4TB4l6QlPh/9M4h45F0oaXJzVYbpr10VSSxJa2pL9LeY/4aZ1n+dE/RC7uxsvdM
         +qA31EylD297Qivi5W9mxnlHXSCr39dSLDLWGyunrMW/6Rq29UDGPCi2vsJPxJFaRf0G
         SCfql5Umfzcqau+BlSWFTaS9e/OnOqp9UNSxXEEAJFpocR84tnF3WJ/D7bkzVqN6MwqP
         /I4v+TmbXd/uCMSAsx79vBQ0esomj5WeNXHm3EILzgUFrUWaHAVS+oldr0IbOhu7ezhs
         dsMQ==
X-Forwarded-Encrypted: i=1; AL+hErFHHbyVSu2/xG49SxnTC8tzEt7hNH1va1/rxtSeQTgKzseZCtZ+KvPP2UJPKszNHmjql4g3PERfHO7P+xoVgw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHUqCP7WdwSWoq8vupYSXrnNbRgpYCg7oZRvyGXuIJSz0Naf8M7
	LEV+pItNdE1IUkQxfgzvqJek3jGLVT3RH1rAvkU2tdzOXwFoVvNQy6Nk48Tixc+wp6J/yrDBMkt
	xGy5Wtn/8MafIRM9Vp93EMgCQBHBRVD8=
X-Gm-Gg: AZFdTZc0HIehiyeTI8x5+EMJRPUpCd0qZ4yurFgRMM1hI8PQrEX20xewOubWeQCH6xu
	1YLugPCH56uDuVs3CqENva8hskIKrBo9TNCsptzimHjhFVt8hNQZjNpMmnPzeeZ42WeIjQ6zHko
	ZXvgxHJzidgJxRHmBcAglauJY3B2VA6L/9jSMmI9G1KF8rVZtkASEKQ/2cknKxb2s+Frj92Dz+b
	JmCWuYnGxMVv1OekDsHV4BWIrL+ogK1OXKtO3zLzKNGRDGvWnS9hoGBGt/k+YCYNC7EWYP9cmrW
	Q8XhrkjyS0dH1I5S0FkhZKhS+MecgG0fBXHEwQZDJv5khjyvzxsfdygm2mM8wwobxlwWzy9FS/L
	2IeXFyXWCfkFckCYQr8x0rWZbxuhimGwW0yNxf3LLjX+8jq94CjbOYPKDzXSRzB56Kv+AJEGSL7
	SsmCgUDzo+n+bS5CmGlGl9xvFszG8aD+FgjxhhF9W5dZeFKeOhIkHgbJF0nIVlSlXsg2M4NFFMz
	Ompkg==
X-Received: by 2002:a05:690c:d17:b0:8b5:ede3:ef27 with SMTP id
 00721157ae682-8b660dd8f27mr43063607b3.62.1796675055270; Mon, 07 Dec 2026
 12:24:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org>
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:03 -0500
X-Gm-Features: Aa3M54qkipqkbWHTd-ps54JdUG6Wnuy5siaonkeP3lECBg8DhbhykoTcXC9YnhI
Message-ID: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261207_122417_084110_A535B283 
X-CRM114-Status: GOOD (  12.22  )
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

Hi Lee.

On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This series addresses ten critical and high issues across Bluetooth
> 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> reference and device teardown serialisation, Intel PCIe ring index and
> NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> lookup safety, and Qualcomm memdump work cancellation.
>
> Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> Cc: Alexander Aring <alex.aring@gmail.com>
> Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> Cc: Chris Lu <chris.lu@mediatek.com>
> Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Cc: Ho-Jeong An <tedd.an@intel.com>
> Cc: Johan Hedberg <johan.hedberg@intel.com>
> Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> Cc: Kiran K <kiran.k@intel.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-bluetooth@vger.kernel.org
> Cc: linux-mediatek@lists.infradead.org
> Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> Cc: Marcel Holtmann <marcel@holtmann.org>
> Cc: Matthias Brugger <matthias.bgg@gmail.com>
> Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> Cc: Sean Wang <sean.wang@mediatek.com>
> Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
>
> Lee Jones (10):
>   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
>   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
>   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
>   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
>   Bluetooth: 6lowpan: Unlink devices without allocation in
>     disconnect_devices()
>   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
>   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
>   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
>   Bluetooth: hci_bcm: Avoid dereferencing freed device in
>     bcm_device_exists()
>   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
>
>  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
>  drivers/bluetooth/btmtkuart.c    |   3 +-
>  drivers/bluetooth/hci_bcm.c      |  22 +++--
>  drivers/bluetooth/hci_qca.c      |   2 +
>  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
>  5 files changed, 120 insertions(+), 86 deletions(-)
>
> --
> 2.56.1.915.g69d5ec7298-goog

Sashiko flagged 2 problem with this set:


--=20
Luiz Augusto von Dentz

