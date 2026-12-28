Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932F4606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 14:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZR5ofRlJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/gJViXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=; b=ZR5ofRlJZEpzuikfUm5k/vMVjp
	vm+2kLFHqEXdqGACf/sCL9SxOGWuhfT/q0afHhwjQZaTZcJXXT5q7LAYG27KnBdyR7lF+OYyMVek/
	0l1UvsXcJtSosSIrbuq/2hrh5S2HE/oonq8Ph9Yk62x1vrkI6izPM+KYg5MR4hLi0cB1VALtsfD5P
	pMRviUXBjX7zrmAcBRMd+YVaJvSZ2fScTqnoXPGJuGxFR+sEC3lbc/o8O6MmmJnBLw2IFNSeXG2vC
	Z37ySW5epOKhxDh+KyVS8ZhQDBsZrhZFhoAjvUsxtsD4M4F7lKkFrkM/B1QgAkNukHdt9k86He260
	PYeVCdnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBIL-00000002Psk-361W;
	Mon, 28 Dec 2026 14:01:49 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBIJ-00000002Prv-24rZ
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 14:01:49 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38a456f1491so2242077eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 28 Dec 2026 06:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466506; x=1799071306; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=;
        b=w/gJViXff7SB1QfRuXRn5opMjE6rexjp1a29EICp+KS5txjolMVTE/ZmlOqRivUlwu
         zRSYx6qagOwdYNG8QDkBTzmzykcQqMXeKM8qF19Hv5I4pWU4Ij2KKgpkGHy0i+Vc6PkO
         Em/KBoELKQI+/9PG+TWGEGpofLOu+OPB5L7QJqaHwQPGnpcmj1k6Z1G5SiaBoF0c9nsF
         aAhBfboN9cCvmIRTuZz3zVZAff979oR860AwblselpSLwMemUGh3psg3WlPpksRhwj5L
         yimklw63Xo6U5iW7Z/bGrSO/rZfiPtddS3MG2ZzDqjGZ4l70LxVFurjNbFOhI8sOcPNQ
         q5GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466506; x=1799071306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=;
        b=mnqKxdsKAVGOtldzqUH+FzjO/ITynJBSFxfFYRhPSm88923qDL6rt6rfLStOFAO+o+
         KCq1bnyuYEkf3QzBmXuszGPVyMJbsdFRybCIMlmx7Tj4y/Q2IFWMB37nxY19yDbXO7eS
         eeaWG4FRqolJtio/xQCU6NJEjPK+rsQIzXXUXvalN8MyvX2NLu1R4fd7+THb4EbbcW/H
         FWGfdAxlt1O0mxKIxwPEq5wf5GWEMwn845aRX/Oy+n+z2nawiu7G9z4cC9TJpU0Hgy+T
         q2iVKyd94ufey2uYKaQIqPwtX/gsqUfp8j4CwEbk1gb2F5ecC50hxXuuiqjxUJ7rI+s1
         hiuQ==
X-Forwarded-Encrypted: i=1; AL+hErFwkJCOVqW5LlzFJPX1emeHfm7uB0EmJ+iyQqO8IxQFHisgY3gXBtxqLL+9vFGCGo1fsvzH6NjrwkIC677mag==@lists.infradead.org
X-Gm-Message-State: AB4q+uGeldILdEMxBqbfjxkcfMUAha4EGCNOKDwAkfr7cWynsZ1aZZOJ
	YoLHiohiv8DcSzi3MPZffInMbbE87ePKNLZBDTcyecE+Jb9br8/VKpSf
X-Gm-Gg: AZFdTZfH7GlcFkY9d7PMbfTnO89zAkWR+YOcSIsxeT4/45EVaUn+v6E0TBtgP9LUx3Q
	nKzY/ieyvqQglQaKzvbX0uCfjJYb2t8Tv0fRUEEw9XdZUbDnE2ib4uJt3wk+qVpkZpKUC6j7WJK
	9H97PHJdP3i5jeGakw+6s9AdG2P/Js67h+rACFur52BYJWaRduRsIYAPtED4a3TWdF4KAxi8Gkl
	1nnKptY7f8dOVdHl7MfW5m+YgV1zlS655eeIeIIxJEtPSSpb4r4EOSrch9KMURPlD1wEhJAp6Es
	6SIC6THCVrhREQXHmpu6crYkm5J37/1cfvQIsywydLRpx8IDeWF6J4picKbHhkpF7HZMJg+4GRe
	AijkMuU457kBSakTAIda56bN/Oi3kVc3KD3aK/AiHg7h7OIsno7WetyZhqVvvxrnm8XfvlkI3+W
	Oq76NnRBechQPuaPcGA1Kiq81QZvcSGDQgFWWoJV/8WdIhqYqzNOqgChz9F8MxiB30N395k5fYv
	VXPzvZYHKAdTPQIe6VWR7tEpTGwkovuvF+vFzkckG0AeV1LDPXWdhVhCFTWyvaMyaVttlSXs6Ir
	advStKiM8k5od6gKvqAoK5BT/5UKOSDaADfxxV1ZTwSvFvpW+mWMYbY2oV+bkhImgBKOHXmti0W
	BalQP+Hmd9RY=
X-Received: by 2002:a05:7301:1293:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38d472d5fe9mr8679286eec.6.1798466506058;
        Mon, 28 Dec 2026 06:01:46 -0800 (PST)
Received: from gmail.com (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm44751878eec.27.2026.12.28.06.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:01:45 -0800 (PST)
Date: Mon, 28 Dec 2026 22:01:38 +0800
From: Gris Ge <cnfourt@gmail.com>
To: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	stable@vger.kernel.org, shayne.chen@mediatek.com,
	sean.wang@mediatek.com, mingyen.hsieh@mediatek.com,
	lucid_duck@justthetip.ca, yu-ching.liu@mediatek.com,
	leon.yen@mediatek.com, linux-wireless@vger.kernel.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
Message-ID: <azJrwjyrIkxkaK5I@gmail.com>
References: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ICa7CxnvZAbNmUVK"
Content-Disposition: inline
In-Reply-To: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
X-PGP-Key: https://keys.openpgp.org/vks/v1/by-fingerprint/48FD6FAE515A77B48436821C8789567B8715CEBC
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_060147_543943_0CC0AC6D 
X-CRM114-Status: GOOD (  10.16  )
X-Spam-Score: 0.6 (/)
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ICa7CxnvZAbNmUVK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:22:50PM +0100, Vincenzo Palazzo wrote:
>
> Adding one more data point, this time on aarch64.
>   CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1-Ubuntu
>   Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/12/2026
>   Workqueue: phy0 mt7925_csa_work [mt7925_common]
>
> Vincent

Hi Vincent,

The bug does not impact 7.0 vanilla kernel(the `mt7925_csa_work()` only
introduced by 7900da40e315 in 7.1), it seems your linux-nvidia-7.0 has
backported wifi patches from 7.1+.

Anyway, nbd has my patch merged into his/her branch:
https://github.com/nbd168/wireless/commit/e238cb144718f05f637162aa81b2e83d78ae5e8f

So I would assume it is on its track to upstream. And the linux-stable robot
will backport to 7.1+ as stated in commit message.

--
Gris Ge

--ICa7CxnvZAbNmUVK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEESP1vrlFad7SENoIch4lWe4cVzrwFAmsya8IACgkQh4lWe4cV
zrxaxRAA3uFdVt2ExYioxTfoPBVX/+k63AMTJqC6NeyhnvQM/qNzEKI8fjjsRMYt
j0fZJuD1JNQbl4fwX0HtZJ5tiil2L50PXwcwOQnvEKxvyaHtdlDv2CeJzZr1Ehm9
G1eganqPCXVyctQTzhZCn4lKNkHp8tyLGludlQKkrnRWoQdyiW/P5e6/mmAYksoV
ocA9eFK6qbKZlu96z51zmYQiSa0fqUUelmXBPcYJaON7dbfqIcoi7sme7E7v75us
xXWIU3eoEubBNI+141SJVwCggXJJ9zui9FxGTtWbd2JK/4AGl3Ow9yJ9L5eoOfVu
RAJv6LsO/eebCfNRdLS9qX3KphNmXgUY2xxSPVhzCoKemB8fbk8Ok76EvuutFEps
LXrfVg2j5Z0z3xLFt6WGZK6+OLxaBrqLrF3+iRoaGiBqavjsLsfe2SnwqMPkZZBp
y18/1NEkwLjKveBCV06cAH0rApW8ohdTxgtn8nbz3FvQ+54fd0z8jxm9WdQsN5jM
FhfUyWQ6MTcyYEJbvigrS0z03lG7d0OcNCed1hgT519VjwDaqAOg7u7GRn54z+aj
vQEeKNe8PAbwolzIU2YtKs1ppSQl6s5hfnuvZP/ArA1kQEWr5biDfJYLrulfstSo
qfLIWz3BK1EOao21tOLrVFhSu1BbD0FO0ycxIvR6kZbt0+B6TjQ=
=2XNJ
-----END PGP SIGNATURE-----

--ICa7CxnvZAbNmUVK--

