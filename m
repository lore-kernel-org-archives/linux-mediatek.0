Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251A3606A33F
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=APVAdqnV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RV3Ed8/v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=; b=APVAdqnV4teGjs5MHs/VJkxQR3
	BJogTLzDdl2pHRUYwKxlJ1R6oBV0h6vf8Tj6q/eyWlE5CIWPPaIhM8vgDfBrSpIETOnNR3o+IRiqd
	B8Ft2Pyujq8seVsY5hWcveNNuDITVmuAY8W2YkaOmol5IBcVSGWPqyME37fx9kG8UEI1FYOxYTlqC
	OG+LoS1kY4BgH69VsRnCcSGNaLOd96ZSxJUE65swcjI81YvIVwC6L5KaqSzhEVuweMM1SY9NEa5Is
	kLsfFk+GLrB+KdF+mF2L88ceNkYz0lrvE132tjGQ9W9/N5kWUh0ZHSh5pwn3tHwzvru4X5oKpyVVB
	ljGkdgWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbppf-0000000H3mb-2moH;
	Fri, 11 Dec 2026 01:53:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbppe-0000000H3mI-3h6K;
	Fri, 11 Dec 2026 01:53:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4CEF843E8E;
	Fri, 11 Dec 2026 01:53:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96FDC1F00A04;
	Fri, 11 Dec 2026 01:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954038;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RV3Ed8/vkQW9Y4a5fWjZcvD6MnatTNKOzgHnHAQbDAZWue1+bNTJSO7zI6eDDQMP2
	 BuK/4KRmrpotZuIoYRrvfPT8mPp1F7tdoNk1XlufD0Lq7DsJXDbNdTWhkb0/tSiasI
	 9wNbpHbNFdxKDxP2fCXn1kt3u51vb2/5Q3lxGxhilxP8a3UsFOyfrrOJ3ob7vg3DGc
	 qAqVKw8alwDmpfVLNzKI73qUCSB4Emn1jbJAoA47qgxZhSleRaj82dvOtWGDOdRCSW
	 u4igs9gYHYotO6DUKl94ricyzji4eAVA0hFh5APB6foESpWPAnP18sBDOWMxp4qeZg
	 uc19xTt3FCDAg==
From: netdev-bot+sinfo@kernel.org
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net 0/3] net: airoha: NPU/PPE IRQ, device-link, and stats
 lifetime fixes
Date: Fri, 11 Dec 2026 01:53:57 +0000
Message-ID: <179695403712.3307.4770971938304445127@kernel.org>
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

