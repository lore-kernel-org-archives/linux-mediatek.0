Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CC2606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gskJ1v3p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGRpnVJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=; b=gskJ1v3pEzev0HzpF3rwIS/KJj
	nMrHd7ga8KhPKXTKJ3zDQHq6wfLRWfX4DRiSv3U0Y1ztOMR72CTelbC77LsGG9iPIbHkdu2hBkOzI
	AN2b6hmpL9AgEn/rKZ/ufQbOl1msKEK2N8RD7mvm/hQIyFv/xcsRB4W+Ckro1mjGts/XJ+Sv2fX8A
	VE12M1xtnAD0c3BKAns5FF3CPpRoX6fA2N749tDIUBRjkggCG0xl0pJZiSVVlMtuhMWMVMWqFS0EH
	cNFSh4EHp1ubsAhH7Jx/84N2rXOqYOi157dPkWkDUX7ejCFwYkeCHTt/Eh2CQFZUW8KEfY/EiZDmb
	YcN4uPXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZttz-00000002ka6-3jB9;
	Sat, 05 Dec 2026 17:50:27 +0000
Received: from mail-oa1-x34.google.com ([2001:4860:4864:20::34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZttw-00000002kZP-0GVp
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:50:26 +0000
Received: by mail-oa1-x34.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1014461fac.3
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:50:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796493022; cv=none;
        d=google.com; s=arc-20260327;
        b=UBfODo1TBkLjbgwGJ91VfZc0emEG9gegsV77/RRLmfFUtKlxLOa+RaRQMdMeLV/dLo
         +RvC1a64e5ThDmJmoZDXLuIRTXpcrprv6b+pNHXcg7q19S9fc7x5j6JWu18GYrRspoxY
         KxVjkcy2HWl9xl7oFkUHeZGq3BwQKQQlffWz7w3Sw4HUc0e2k9LnsK3Dlczkagiokwcg
         joEa3QxikJQT1bGAksLJiaEf4FbGpYXn8EPQjGdLv/nW7BvEyB9camwKEquBIxFzIJog
         aAcW1qO808Qundz/ZpSSnKAfu/skkp+kARJbbJHO8m+JdLykxx5G+pB4wGxTBrkkTQ9Y
         WiQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        fh=H4q23/eGL+ogg6jikg6YY8a83iA5z9c7YNeL4QR2gdA=;
        b=a/aook8HwWtmmkKMENnlgw7QODmpGpNxUSouOFMxZHDeb9r3b/1Pr0DZvNsDxqB02d
         JoKwlpmmv4f5cHZYtAme1FUOgZMd5dJAqthGRaWDhBpCFntdbZZdS9HLkRK9d8KL3dEo
         TM3/Gvclgiy+hB/S7s/Z+wRXhnoJGsJoJjgqJSF79Pk5XUkmFLGfIH1dHjQb8j6VDNSZ
         NZS65al3w+1aIhHdkfW9kKng5M72B2x4BwyEw9J5JTJq02scX64ukoVL054daOvOo4Ra
         +EfCwKc6m+MOLaRcgk8zZ3g6tX03JGNdMUsYiDTm56fiv+yuIthQGjhXDkI7zUVyWS0R
         g1NQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493022; x=1797097822; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=gGRpnVJKoszbYfW8jMJ4WC5xSHUzDEWeZ7ylgR5UoQPf3aavUh0LAHUkasmztU4MDm
         W+iXT7tI5lecVEbVpHrNzrkI8CU8DKQER1IGMdwygOE93Imhw2D5pIwUg+8OXxCPJcYP
         L3LerqdA5YsQXKwv0j9IYodhNGmyou+G911G7Qjr3bV1qPtembg63+v4e7BXTWMFuafe
         l7IoQsLkHi/9QhHYCNo+6+M26A1lfcIe2mZRiSJfujHk2HC7NuFE0GrRTJ3wbYjvif9w
         Npx01evanctvOCxqbjkn+h0e/Yh5wsXWJq6eyg/D5bg3oAEuutexKlgMjw/8zmKZ9/hk
         fgJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493022; x=1797097822;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=u3KJqpCXFKoVR1ANOMZyrxdPgOo85j9F8MDP4N6PXdeTFTf2RYg+hvHOIQtck6s+L8
         cHh5hjeasAcy+Q7agatSY2J5aLHQ5lxLURqKhd2kzoZclDYrYSWPYdWCOVa2ZAzo9AsV
         nPDKII71mpeHJC2Khk0IvzD8jj89803uipdGrx2VmwbXLY6dLDsKDYlT0Gls1bPrIzEn
         dyHfzvY/drRC/nBjfnEge7A06pfLm2iAkOJtsKVoKl7hXOiK21ZP5XIKE0H95+KMYSig
         Sd1eEDKCyp7ZIgY7CDiTDHZZOyDp3N78X/9DaiLnrSldszsSyk3uK3KEf793dwQxXCNK
         bxpg==
X-Forwarded-Encrypted: i=1; AL+hErEeQl57pajvgzKGk/YHkGVNOHY2kWTFgN2F0u3pLDWYPsO13JQPq6alk/8I3BtnHp5Kl5i28alNZQSqCOagqA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGFI7Enm1OB/UhvUNFhG3kJSC41mxHZV+zqBCo4IC6la1RM/nQ3
	/CyDX3TpWUH2srDZVjIA/CnhoenGl6bqjqQwhRwyt1kfNdrqeBw2RzzPJTNojKl/Usm0BEdF+SM
	fd5e4WpJAEoF2z02oc4/zF+GCIYjafbk=
X-Gm-Gg: AZFdTZdikURL1v2mzG7DweYhW6Dx16emXmNEOKIhIrJ/fYOqnThESvzdCl6XwkbPoHE
	RwgNR3E9bOMvCuoL0YA0tcAyXAycnAAoL05OpdY/3wt8z721tO+phRxP6sQG5Zngwyy5y+skSiH
	VO24imkpfg3UIjPmE7P4gmMr79CeL4k5jO8ucxDItIEDbiPJvdoQiWzVwHcZol46etxIQ8XB0kT
	kOL3V7joibZ1ZVCgwQeg3BlNP2TCYnmMX86u5yTzlgkuz9QJuof+D8W00ITMDsGN4DojHSFjkmc
	Vc9aSW57AAbImcSp+wRLbXQa71/oTKpzkvn1F4enTvZfpLril+IZLHAD5N+bmCvaEvWA/+4JdnT
	AJe3r+Or4SY+j+503vCNSK/A+xcYGhr+0hDRtPqG7XuUi7BjTXVBdwMlffa3DG3lo068Qy34h0w
	skIEAEgolBlRs6lJSDihIjQ3EPk2f739k=
X-Received: by 2002:a05:6870:2f0b:b0:475:e2e9:4f55 with SMTP id
 586e51a60fabf-4e3d6608462mr5076824fac.35.1796493022393; Sat, 05 Dec 2026
 09:50:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205172152.3142989-1-hjf3108@gmail.com> <179649173545.3305.17875935913926139200@kernel.org>
In-Reply-To: <179649173545.3305.17875935913926139200@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 01:49:44 +0800
X-Gm-Features: Aa3M54pB2BYr7vmtbB8baJoJkTWsds9DQJDCrWgye1vOdvfW94gBEOoReYcISyA
Message-ID: <CABOQOSWBFS-gZSFbm0v4CD3k8+sSh=-mYjat+_N_ORWakfvKqg@mail.gmail.com>
Subject: Re: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support
 for RT3883 and related SoCs
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_095024_137338_074B4A45 
X-CRM114-Status: GOOD (  19.27  )
X-Spam-Score: -1.9 (-)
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

On Sun, 6 Dec 2026 at 01:28, <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
Only the first commit is a fix, and is obtained from the github link.
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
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
Other patches do not seem to affect existing chip support, only the
new RT3883 added here.

