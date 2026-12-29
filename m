Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EA0606A335
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 19:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tlbZZtwm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Rs34aq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=; b=tlbZZtwmW83W7L
	V4PUHp9NJ7P7ucqBSDtAWD5a6XNWUpqSOSpiKORhcKd7PoLDzND7seVEmW/uhRpeEqN00FPDrl1lz
	EWoIeadjkVF6MgANPWjG3DfYAz/hqIFvT9hNuWOCB/SpCppLVxWclArvH1yGLHzdsnCIOrRyYQ+49
	tXOObLuGKcPr2Td+6SgFXDZf3fFpIjtI8q/HcTaiPeo0S10fRdr6YQ3KruAMNDN/1c9tjCR2RcKY8
	/+J+E1oIwEtoYL27kj2zY1MSW9sg8Rh03i0DksR4TXUXsEAarx89+3gccenV4BO7cXj6wl7Rks9T9
	VfVWazS4hrHQPwxrB/eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicai-00000004SUh-2QkK;
	Tue, 29 Dec 2026 19:10:36 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicaf-00000004STh-2dsD
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 19:10:35 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so7909433a12.2
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 11:10:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571431; cv=none;
        d=google.com; s=arc-20260327;
        b=SXFQbGvb7QNJIEHWce5u01Ipi551Sazji6IYV7HyphmAuA8DhmK+63b5cKFup5WmN4
         h9kQY0X3iaQ5DUMSmWzu0oeTpJhLA0S9/EPKnUM9HUNszLxLniTu6TJZgnQ7oNgFJ2A9
         whkSQBeTg586ixSygweGzRWnFsKv4CJfKfni0EtPSuYL+368EkR9MHrWmMSjBjk8GeeI
         /FwNsDNSf0K0FTEO+QkO2m8VD7U/nF0vUnI5viJndF+KyJOmcofIcgtgY7ZVlu5Q4MiX
         gLuu14XeaqUAozgCOTiOuONATQMbRx4ZvaR0y+04XFUZv81yDuF1m1Bp5s0bf4xvdqOB
         WU6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        fh=+EkCmj53GvwTF2b6fpABoS0W3by294Hc9AECQqm7KYk=;
        b=CEqSY8G0xuBMdVNZV9Z/v2BNhYc2j3QtyBGRv3BfFG5+c66Yw5voTO/nko4suWd9cI
         8Vqj3o0iTIUm5oriQpQM5TxAsWopSqZBZDEzKOsfe+m+HfXBlsHmhRuzQygF63dra1E9
         ByydLWOnCWMbpoymGFSyKWlMM9qafBIz84lK26uGkd8qL1iIgh5mg2BMKWo+ritbFHVO
         zmFW3P4M8vUMZaz2cZpU/ioeznnBIuQxTSHOSQ5BAd9A0HVok15i32Vjbl6IEES7N+zm
         S8LWeLCBzIkQeZ8XGpWvwH5m9A3jTTR+9Mobmc63CVn9Rv1E7Ay30dbLs3Yhj2rwKbLi
         YUPA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571431; x=1799176231; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=x+Rs34aquALBwCntflYUhbf1RxWYCUMocgk14gr1/uf9q7EIMq201iVw8Zu0gojkyL
         W4xmI2XRbF6jckNEicpbR7HyeSxIHMvFm+q/NU/TuhRNVjdUP0GEw3zIs/qba8J4oJY3
         AtPQnTPOjiv++ysd9Hw+tXZU/mRwnc2mHHrEzySOK6QbO+NnnVxYQDteQxK2B0lJaruK
         daoTsDFa1apQVwGGYd+UEJLQLVsWPWWTjDf756MmtV4NbE8iTBF4cPztXDRlO7GEaLm2
         WQVYeHmgcyYTQ9MFUr6F3zhlPkkAuO1A9rP4VhE09mdhLB3I6B/zn5R7NWQHUpUl6KBP
         JxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571431; x=1799176231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=mksI89Fxcaxrl4ViEniGDupdxAHu0B7v0Pe+oi4bTd2J1o76Eg9RuzkXf8roIkCMS1
         S5U3tVhgGbsh5x6pODvxINQ2m6K/SfYWdtVBTxBympQB/tu88MrumZnqe0CDv/G8I72F
         oP+HaowC9YLUp1XhbZPdKbhqKQUBOJr8tCQ5p+TmHTDiszD2+Z0hw5c1gNAVByO6YJHD
         8UjMtHz9P6AkGGuzwNmey6oY3a42QeKToby/A6v/jTYErIaB51x0wUSrpZmn895wid8t
         PR/W/Kdg73lY2UOmWSYdPH5XQ63/UbXkT2ojQnUWW6jQPCHOVq5pGPGGoxhD3NsqW9EB
         9qCQ==
X-Forwarded-Encrypted: i=1; AL+hErEEeKVlbtrvXAvXt3OxoH/mWoEb8y5xfYq/Nn6e+lffeN0oxXTzEuDgMafNco0Q0LIdTXXCAyk4FaVb0iD9JQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHLmBOHydzKChpU+CdcEN7IYWgAvZ6MBfqKfvMUzDq8M+8BFOaY
	P2WZej0gpC0F9ZM2fyptIHhVDYFIPa52sJRz/4uDxWSH7/VZstrF+VYVFIvIwvjUktjhQFo1/Y/
	AX8/qcjEPJ5ZnmRgCYBN1Mb7x29yzGB0=
X-Gm-Gg: AZFdTZefs/Qrq/k4G3pZEWnUdl6Scw+EJR57hwJLPznVo95orrQktsN0y65rys1ZaWw
	EGmZUWNSgC23hRQpTg+C6X0MDz+8Z3EpqTTVmpUfnOZSS8Oy/74kuX4XhjvWTZDIk+uIkZg5CtV
	ud+4KoaUPOLtghVFfvP67EEliG4dC+ZU2PQr4ibtyajrIjbhPy1Ys/Uxaxt9zqx8W4YBfjoPXGp
	OMBppRQDJ/PCkgmaRIPhncULGWxNd4loQ0xc3Em942N8qNv0Oruzc5f7Vt/VhnjGa6iNin6I+gy
	9g15w7kGpPJmv2JUCIsQ2iI4fz+fMQ+q40WHCUEQEmythSUHltjzs8h2g8qSk4jJqKa1LzSB10t
	JT8vsP7acUsiht6G6IQRSBaGPgbAnocfQ/NzFDexSJZcVrKw3mtZJbz19eJ0HrG20HHoXb03wkK
	cpt8Ia+TBNu5tPZg==
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6d2fcc616c2mr11380792a12.2.1798571430931; Tue, 29 Dec 2026
 11:10:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
 <azJrwjyrIkxkaK5I@gmail.com>
In-Reply-To: <azJrwjyrIkxkaK5I@gmail.com>
From: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Date: Tue, 29 Dec 2026 20:10:19 +0100
X-Gm-Features: Aa3M54oR5SJK0qfUdf9kSfGO8csrvrbPZqz_J8X63T0GZ4g_4WTAbKxAeh0i1go
Message-ID: <CAKy8djQSiYUQHZBS+NLn8M-Z8WpR9pH9TMKsDE9a1ZGRFZQsaQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
To: Gris Ge <cnfourt@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	stable@vger.kernel.org, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, 
	yu-ching.liu@mediatek.com, leon.yen@mediatek.com, 
	linux-wireless@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_111033_689263_88875AAB 
X-CRM114-Status: GOOD (  15.67  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gris,

Thanks so much for the feedback!

I checked the Ubuntu nvidia kernel again. The patch does not look
landed yet. Noble is still on linux-nvidia-7.0, latest in updates is
7.0.0-1028.29~24.04.1, and the changelog does not mention
e238cb144718. There is no linux-nvidia-7.1 package, so the stable
backport to 7.1+ will not reach this Spark by itself.

Cheers!

Vincent

On Mon, Dec 28, 2026 at 3:01=E2=80=AFPM Gris Ge <cnfourt@gmail.com> wrote:
>
> On Mon, Dec 28, 2026 at 02:22:50PM +0100, Vincenzo Palazzo wrote:
> >
> > Adding one more data point, this time on aarch64.
> >   CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1=
-Ubuntu
> >   Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/1=
2/2026
> >   Workqueue: phy0 mt7925_csa_work [mt7925_common]
> >
> > Vincent
>
> Hi Vincent,
>
> The bug does not impact 7.0 vanilla kernel(the `mt7925_csa_work()` only
> introduced by 7900da40e315 in 7.1), it seems your linux-nvidia-7.0 has
> backported wifi patches from 7.1+.
>
> Anyway, nbd has my patch merged into his/her branch:
> https://github.com/nbd168/wireless/commit/e238cb144718f05f637162aa81b2e83=
d78ae5e8f
>
> So I would assume it is on its track to upstream. And the linux-stable ro=
bot
> will backport to 7.1+ as stated in commit message.
>
> --
> Gris Ge

