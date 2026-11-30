Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58335606A320
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 21:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lvWN3PIU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfydC4d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1DNEsIMCCUiqzTuqPnZMpE12ccJubPPU8CxpHo52oFo=; b=lvWN3PIUEromZ7
	iYKhukL1dxECEzWkTUsgrAY5Jz32JJ4zYblk0ocZ9u+2/HXUgv3P2HG5mPCZuQMxIeX6E5pO1nLyN
	ADFV3dl+GzmO2H/FVu0e6T/bUej5PYX12qj0xyCjoZUzW2Ab9V59iO3L6fX/rO+4RWCF95kzpdHmD
	HD8B91rDvfJCH1PquHmS3I8Ci8aiFIPAu44PZhuuDeLCOkQpjlKduTps7+r7G2lWcrBf21bkCod6g
	hdtpRy7NKI5RknINUSGMGUeGaE+rxGO8EmrRe5a+7h2eIpBKjwArESCiWH4wkfhGIPHAizMfieEby
	c0Vo4BlWENgBrXLlq2vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8mC-00000005r85-44ds;
	Mon, 30 Nov 2026 21:19:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8mC-00000005r7z-04YS
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 21:19:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7349412A1
	for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 21:19:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C47D1F0092C
	for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 21:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073546;
	bh=1DNEsIMCCUiqzTuqPnZMpE12ccJubPPU8CxpHo52oFo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lcfydC4dfz2Fqb0RIGiCqyijUzcUZuXLeuNhT3ncjzMN9j2dD/GuSRAouvoZBGfTv
	 JUYn6IQpeLaFR9HUNIENy7GBdozuimpv56QAmorUDLw1vJrlmRxoaapQzKoDHIzgwF
	 NlU4jfFAR2lF1XtAeD6T1FS5K45ROALC4elYzju7wj8034Pc2JJExqFsiaMm2B81mV
	 AU2W8T7WeQuR2QWkBttpp6js+KklqKTSy8CzWQIEEQ0KbIQpgfQoTPuI3hwYm/mIeH
	 s1jr14xQ7PGej4OjMdurgU5J/rHJO8SULUzaQvkGFFKqqkhZixK9SGqSL8Fc3WwEcA
	 m0QySIAozfmDw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ace304021eso107930631fa.2
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 13:19:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGUNLTupLHIsP5MEqB9myj3Kps9nAPrdAarBcQ08X2jyw78eiswBYjGR0jQorbyVMFEX3bG1eFVSntNbd3k0g==@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZAUIuBc1yPeSCjuNBKbRYG9bnV2eQ0Z4RuTJNyfyctLr3V/Zu
	yZabniZ+SDtGombqLMKnyA9o+l+QWwKSA20u9F1hLNLnPdlTm5ZwM38CTGlcN716gQ8LlFUHEd+
	ANSfdPNRNo6HtXwTFxFavSCaaCk0Euvk=
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c33a8b0b9dmr4410575e87.63.1796073545090; Mon, 30 Nov 2026
 13:19:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261110094339.749110-1-zhengping.zhang@airoha.com>
 <695991a0-ae67-4ce0-9b92-f191ae97a468@iopsys.eu> <CAD++jL=_q3SWsh6AW6PLOC=h-z-h-N8AcC8SRCPVKsbzEPktfg@mail.gmail.com>
 <av_rHJ5W-mq3UAZ3@mediatek.com>
In-Reply-To: <av_rHJ5W-mq3UAZ3@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:18:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
X-Gm-Features: Aa3M54pl1ovwhkQCjpXC8zG_GsWMv_zIw_MwExYHWUmzHmBdKT7JHmo_s_U3TM4
Message-ID: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: airoha: configure GPIO muxes explicitly
 and fix pad mappings
To: Zhengping Zhang <zhengping.zhang@airoha.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, lorenzo@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, brgl@kernel.org, naseefkm@gmail.com, 
	benjamin.larsson@genexis.eu, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, lei.dong@airoha.com, ansuelsmth@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 7:39=E2=80=AFAM Zhengping Zhang
<zhengping.zhang@airoha.com> wrote:

> Thanks for the feedback. I investigated the formatting issues on my
> side, but have not yet been able to reproduce the problem.

Maybe something transient. Ignore it, fix the issues found by
Sashiko and others and repost the series. If b4 can work with
the series then so can I.

Yours,
Linus Walleij

