Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0EB606A327
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 11:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4GuNE1YV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqeBNuK9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=; b=4GuNE1YVVI56/Pi1xqaXngkWay
	Kd4uhm0q90Wg6kHKCl69xpaXW5c+fFWpWZhJnqFPvZtGW7XCtUcOWA9pV1iwbpfQ7c8zUW/mRdtdQ
	1bFmFLhgLwFR4n2cb7QnHDdGzV44QSmWQetF/yI5GTqFt2jaGHvxZ8ypPAMhzYrwzvc8fYD/JslsX
	Yl1w5TObmVyE9DNypoHcYDcsUJHy/C6mZkbuKxXpP435L5jy2svfjSrpgKizl6ZVAh6ZvERpqjfsh
	ItGYNP5hbEY+bNYo14HSGPzR2taNiFCe2dokx0WI70/8BKioLD3VNFjQ2XcmJdhYgiOFklnu1k6wF
	bwiTAIPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiht-0000000BLMr-2fIJ;
	Wed, 02 Dec 2026 11:41:08 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYihr-0000000BLM2-2uSd
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 11:41:04 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5279702a91.0
        for <linux-mediatek@lists.infradead.org>; Wed, 02 Dec 2026 03:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211662; x=1796816462; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
        b=kqeBNuK9zRaJGWnbeaTwBBamxUBF74I6CUl7yW7HCyd4ZyxgxkOPW/zLhq2w/5z7zc
         9WP5v4Xhfl4ZnJud+i9R7D4mAiHY9LsKpn5UKFKtVwA8mrtrSt2kCg9cxNLQrlSskrrM
         vacoNTW/8GLc2pUmdqTjPV58gYRk04FTjrfbwVc8HF9tMzBoCEYCQuAGM6Tg1GDDc5Ek
         bCBZm6FgGb5qhUL0ebFns8o70SD9x3wnA+WLMbKxJC2wpe/Azx8Q6Fwrgtg4NcjpHVEy
         JcPxSSrO0Qc/JrETu9fqaHeZhLeEnEI9kz9+7LK+Y4xZ1t9wIe0F89VOGbDXvesqT7tc
         12Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211662; x=1796816462;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
        b=DLCGWROLlUfUKZzFPKY1oOhJFp2lMLihftPyNjIHOGKoczWG47A1jDXQYX8uQBuawB
         jih+bckonM+4H+/e1r8M5zMi8JizYQKgC4K/vrYfD6qGp5prByAmtwYlQahARQP/yV8v
         dZOHQTAHlJz/s3EJVVUjjU5lWIUERx4yxbXWmf2gP1OVmzAnT1i8jK2EzHqBtRnBrFMn
         6W8Vyb7Jq+lxPCL80GsKiXLOO6TcERP7SCaLKhOC8BizwGgAWzT+BE4KvrtRw0SifXFa
         b0jmz8GBoKnUK+wKbn6SD01zO0ZTb5RE65yGtQm6UZkRZR6jxWAOfdhWLvEW0Z1BHEFw
         4y0Q==
X-Forwarded-Encrypted: i=1; AL+hErFmme6LOPtEkxjGZvWupElINlPCWosKwwSfIzVqQYXsSZLhBc/X93xhr/FLDx/MBgTyVKUe5J09XodeUCiMjg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+n3oa1zlECToZlOpVOo4yuHlCUZKHKEAjUmMrQusMM1w6I7ymD
	wNmX95A9D8+EOektJXZ/f8uOoIRoBQF2EhlSoscClVsyWBFO56o4Lz8B
X-Gm-Gg: AZFdTZcwXD2PLriJHPKrrMRLh8Dd/g0jV2oA4lxroh4y0PunAGXbSb5RQ/16VQY4hrN
	bL0ceavRbi/xPzl8RoK65buPQy+YHmHh+0i4LlG4fdG5SFQRYqxc3krXLOvIJtzvsrG6tOD/PV6
	DMG4+38O3XTAfMfhqOeti4+oiYQI+HenrC+nQmNiDUquEJkUlHJf49cmr2rV4i/ezceWjlR4WRn
	ir8lAeLjwfKW0xl8ugF4hbOVMzZS/4EPlaNKmirJHDfqOo8bnWxzQQvhrglVmvTMtqMmJBZa9ka
	OH7cdYk6domKM4qjb6YPPnjf6EzTdiL0zjdkjJeLdz7ugb077ukQizdZ3uoTqb4zBfdJP8XNZax
	oa0GnWK+1BlLKMszS2Gr5oooeVANBfD5Amya616U/ZDBbdIxci2dIn6tDHDeHp5ofNa/45ve1j3
	CfLk5SJx9kYzCl+5PYqmLnnltr6bnBnQNFTIbavg05QxPZ3ziOrSWjSXASi/HQd2jh1VxCezbAG
	tlA7t/J2FHgBkT33n2zo0fn5ijIVqZVpKBi03kVuW9Fmz2DJW7xK8piKxU4BbrF26PHQtjDtyf9
	7Z8wffaXwxVPCdziYIzrmzdF/T5r2bFkZUu8+Z7CuXB3c2OHbQEGKJCxexTZN5/0
X-Received: by 2002:a17:90b:5303:b0:3b4:41a8:7850 with SMTP id 98e67ed59e1d1-3b441a87c7bmr35543642a91.6.1796211662219;
        Wed, 02 Dec 2026 03:41:02 -0800 (PST)
Received: from gmail.com (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm65285647a91.15.2026.12.02.03.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:41:01 -0800 (PST)
Date: Wed, 2 Dec 2026 19:40:54 +0800
From: Gris Ge <cnfourt@gmail.com>
To: Mattia Rombi <mattyro96@gmail.com>
Cc: Andreas Haerter <ah@foundata.com>, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	Leon Yen <leon.yen@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
Message-ID: <axADv8ay6IjAzhR1@gmail.com>
References: <20261025140123.12056-1-cnfourt@gmail.com>
 <20261106055710.222567-1-ah@foundata.com>
 <179620767096.34185.3417221790955648382@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Z2Z+q7R9NwzMhjQU"
Content-Disposition: inline
In-Reply-To: <179620767096.34185.3417221790955648382@gmail.com>
X-PGP-Key: https://keys.openpgp.org/vks/v1/by-fingerprint/48FD6FAE515A77B48436821C8789567B8715CEBC
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_034103_737024_7DDCB72D 
X-CRM114-Status: GOOD (  13.03  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Z2Z+q7R9NwzMhjQU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 11:34:30AM +0100, Mattia Rombi wrote:
> On Fri, Nov 06, 2026 at 05:57 UTC, Andreas Haerter wrote:
>=20
> The aftermath was the same as yours: WiFi never came back, the reboot
> hung on services that ignored SIGKILL, and the machine needed a forced
> power-off.
>=20
> I have no reproducer and have not run the patch, so no Tested-by.
>=20
> Thanks,
> Mattia Rombi

Hi Mattia Rombi,

I have a consistent remote reproducer script using CSA(don't want to share =
out
publicly) and confirmed the fix of panic. And also have been used this patc=
h on
my laptop since I posted, never panic again.

Hopefully we could get some maintainer review soon.

Best regards!

--=20
Gris Ge

--Z2Z+q7R9NwzMhjQU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEESP1vrlFad7SENoIch4lWe4cVzrwFAmsQA78ACgkQh4lWe4cV
zryb5hAAy5nCsKnia7DWk+RQFccDftIu20cmprZKCtuLIDTM8kId9GEBSDMH6hNr
EfrZRGfqKI/iEBKvO6roOh1pn/knJ6LdaSGtCqvvf8yBxLyRuSeN5GJNc0xEEEL6
zhiSXJvCjMBHp71VYphV+U4E5jQJCTFYLFDVGGYLQWrUzZ1wVn6lHcbmLGU1GMOr
NrT3vcDlSpYERb1DCfK+u7plgk6esYMw+hIqG2p/bqclLs6EZbSGXcGrPxWsdeQY
GPg2slF51Pzng5ZSP/SWldD2z6Qz+teB0+Km+XN2GjBqFFDiioPwx1hjTtAaNg/Y
kvzMRzw7qDXFFxYZ3u5Qsj7c5v3J9iObG/D8/ar4xiNYNSlVz1xklAmFac31dO9D
LkDzraCxa32CI0GRZQZ7KaZjyHcUaaSKAieIITCyN0R4nCUFH/sNaNAPqdXpyZ9k
MG4xFzHqMhxqri9o7Nqda6Ls9vSlexN4Z/L/fJktBFauuH/6hwRDPhFt/NIB/Lfe
VkzjM2obk3w5tXUsptYLjd+1HFx/xPYoV7mVqeExAPWsi6ZtdWDigArZskgCfTPe
iSUCUQdfzsVQHSBAJa8NVPXZthxRjYf3pd9LdRfYrHNCvazMJRacpNB5FGUNNCM/
Ec2mxTUg80yYlkGmB+KdEKbOl1uXTSOaG3fzY4z5vWAmoH/mbcQ=
=pPaB
-----END PGP SIGNATURE-----

--Z2Z+q7R9NwzMhjQU--

