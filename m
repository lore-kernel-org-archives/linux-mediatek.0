Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99121606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 09:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WiUGGPk4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvLY/n2Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=; b=WiUGGPk4TcxpLdLU2FcO/0j9BT
	p5qzIvdsWydM9OLCVvpdQEKxbGIJ+iTYJ/pjm4rsLk1daC+eKRWKF/nT0cqJQ3npPW2fkmOYqP0Z5
	iImg5YqjpHBQ4rSdJ8jxwFfRicUfJdfNGr5319zOGmbLZRF0xmlSjR4AanrHYp3zPctoxBudp9aJo
	XmhpkZdDH1FnYYiRBIteY2K7xHqQFp+dc9Nt9a0K2x2nBXaLPoUXgM3G7h+nolubCtD0OxUrQKT9q
	6hUErPqghgikhqmbACw9ou0XE6Tn6tIxnddM5Df6epbobecAj7cYAew+OwpbmZ8qy77vvrcZmedSF
	67ctxKnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIle-0000000CtwE-2SZA;
	Wed, 23 Dec 2026 09:36:18 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIlc-0000000Ctv8-1Wcn
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 09:36:17 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b91ed58f1fso11188107b3.2
        for <linux-mediatek@lists.infradead.org>; Wed, 23 Dec 2026 01:36:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018575; cv=none;
        d=google.com; s=arc-20260327;
        b=YdcLLiUttYlUM/FR88923sRsrSMbRIXbnGw/744zOsPLzqTK4+oSK/59ioYMscD551
         b8qmhKfqyixVJLMffuPWfKJPSmJZEvjIHVyx05yrCV9ANbMtSqaZzWytUG8Wg1gF5R2C
         xcPDt5Ryy73AmigvMTG+p0W/Zb1gHi4039hxo4YRpMx8otcBGuPdbIA6glHnxOnGvS3D
         0Pk13Hgkc6fpTc9o/c0Ud+Ms0x9Hp9W6m5xGSY0B31jiE297YrHjViei22qMdiOrNrd/
         0Bw4rVDG0IM/6VMcKu7PX5dqmp9CSgg1Ff9rw6rxPujr9jUkAqSv/nFKF2EAe3f8L0S8
         Pt3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        fh=JbBCeWjvYVlfzseTx8TcQc8g48GyRcEbHwP7N4dbzP8=;
        b=oRoE/G9OD1TPODyFXNsUL5mrZtI0oD3T8/cie2ICwCysUptXo2oS9YAGyQ0I9eU/D6
         qKsh+V3nsIqHHU7cjJaQVbrSUbYVjklBcQHQDumSopK3QtixS5z99SPAN0gpm4HNAD2Z
         dcLIAN+BGa11A2GvnfboZNeb0mYXPh//CDrev1iLmFrUanS26wSB8jBWyDE9idI8GslW
         C5gvn/V+NEcE0VoDMQUeAjdDuL3cKcBeUsqW/7fMLd7vFVT+zzXsOy1+6ME0x3bPVONF
         7SVzpCzA+Nf7u1Rv48EPs5PMJXmI6o0h5f6SLOYfB4rKhSB5Taa+CaP45llofM5aC7qQ
         MTGQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018575; x=1798623375; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        b=vvLY/n2ZQwhq6AyKqChgom8ZUQZhMsOc2r1OkxYcsEj9mfCg+/i9DJKD08TxF4Jc7u
         LH7L5VEhhyFsC71SWYmBu13Wd6oXdGXhi4PBoACZcMMoOThbx7dCBoy6EEIPUa7l3QEs
         8+mVwn3QgJh3shniOMYE6nTzpMNlgLYPetePOyMieYwWW93kdHOszqc0sAIloI5IyxuI
         g4UJA/x6X8AtJV3hJOxkyNc8pzdPJuoy4n/+32n02KRbnZJVdOUMWRTDQurgkUccXAD0
         xZ/wCF/u+0abirWa8RVX6gYnxBbrT+13JSSOcN7ncfgYt5Y2gy2eCsxptuf/s4CTT0d5
         v1ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018575; x=1798623375;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        b=DY7pg9hneTHAq97NpcoAiRvJfBmW/QmPmQg+hll/UdiSShjXNaBIiNTDed0m5s+PTc
         zBArl5/fF6mfc8gkLYBRDRlN/M/LvdFpajR6oOerVNXot/rNZPa83UswH8FMIkb8eS45
         dN03HGrCfPnuCw8MosqNfbmQsp3URupPi6lzX2fmyvkF/jOW4sexvsHtdfs0A14KfGmx
         V/LLQGAFdTsccuTH5x9x2FFr9lQ8xXUgtk1ck8qRJv07gtaNnbXKwmhamn5YJV9QRJn9
         QBBkSNrG6OB6jhgyL1wALxJ+0Nv6293bvY5udJeEbZ6jpW/rcIPtf4th6rVk5Zxd6pOe
         S9sw==
X-Forwarded-Encrypted: i=1; AL+hErFGTuifV0n/13Qx4rS+NkJMttaT/RI8ljLBOWrpaXECP+tTnX9tV8ZgDl1VXLcMRS2YUjLo4dJd2KZNklpJ+w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHsCQp0it97MQQOQAsPlx9omFLnvpcHhr5BWQ2igPGRklsGwfhG
	v81ELR9HKGsSzDSfEphwbSUYKq8YVEQovyE9Zhz10OKjcXABjiHBTCvQrUlSGU4zMHECEHT/6bO
	IYGt3fSxyUIp8Ui3UfIfWbE8o3wyZJxo=
X-Gm-Gg: AZFdTZd8u5f+LzCHJPGayVfJNUjY2VWfL8bAL/NyGNxpLPWT3ZD914GDW0LlmGieQOx
	cvA/rSVOrlYeTjDS+iq8g7PrhpuRlIizop25a6Hq0CKAtWghq0mwDFeJesTcKIjlzrX4/bDxmRh
	mjRLEbHhmKTbUNXiGdEEfll0Mvfv5bZNinYVlS1648WXUmD3NinDi7GIy8eb8rDEF47qQcZiuCl
	Tw6Or8lhTEP0mAh6k3uhGIrOisuvDIZZbFr2kde0hEJVi0OVIgYIGuLeiTswxd+mUm78jKN707j
	zJJAnC0IxNtmhGn5opNSV2MtudyQ6mgDhcNJxd1J3vpNq5Ju08CGsj8RdDAprf9kyw2rVYe0b7Z
	l/YcFsrJgBACAriKboCAQiZmjvFQwIP9M6zoSNCMXfLnQSkLKvsJa+Fzwt2yu0OqWtX48eaJmUq
	rxONQZ+CEfknUuehwsU/8X8ASwpusyOcttAiSqUp1tPDu7Ec8G5yw/g/dcv06fos8DeDYemtnbM
	7Eqk2bHQ89mt5zzLUXXz67ORVkyyWmZWkLX+UjVtQ==
X-Received: by 2002:a05:690e:1408:b0:681:ef45:b312 with SMTP id
 956f58d0204a3-6820eb5ee8emr1589971d50.38.1798018574594; Wed, 23 Dec 2026
 01:36:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 04:36:14 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <179801612757.3287.5526043399293969789@kernel.org>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com> <179801612757.3287.5526043399293969789@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 23 Dec 2026 04:36:14 -0500
X-Gm-Features: Aa3M54pIDPJP4o0qTNH2vaWbX0o7qSp9z7a61t3CdYqXg6h3wsB40frI50RwKN4
Message-ID: <CAKb52USZtcRc-BPcrcpgWA2FFJCMGnjmv56fcq_QLu8dQt0AMg@mail.gmail.com>
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance PPE resource lifetimes
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>, netdev@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_013616_437620_2C1F774C 
X-CRM114-Status: GOOD (  16.30  )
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

Hi,

These findings came from LLM-assisted source-code review while preparing
the MT7620 PPE work. I have now compared two WE826-T2 RAM kernels with
the same test-only trace points for hash bucket allocation and release,
first with the three resource fixes reverted, then with them restored.

Without the fixes, both driver removal/rebind cycles left ppe0 in
debugfs and logged a duplicate directory on rebind. In each cycle
neither the old L2 bucket nor the cookie bucket was freed. With the
fixes, each was freed once during removal, ppe0 disappeared, and both
rebinds succeeded without the debugfs error. Network traffic resumed
in both kernels. This tests single-PPE cleanup, not multiple PPEs or
the total amount of leaked memory.

I also found that the allocation-failure rationale for patch 1/3 is
incorrect on the current kernel. Since 2d22ecf6db1c
("lib/rhashtable: guarantee initial hashtable allocation"),
rhashtable_init() retries initial allocation with __GFP_NOFAIL.
Its parameter checks cannot fail for mtk_flow_l2_ht_params as defined.
I will drop patch 1 from the next revision.

I will include the discovery method and the test scope in that revision.

Best regards,
Gleb


On Wed, 23 Dec 2026 08:55:27 +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

