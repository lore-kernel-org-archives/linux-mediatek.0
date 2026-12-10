Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9900E606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 16:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iTNavvQ6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFkUZavI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=; b=iTNavvQ6Ml7Mn6sbLySbWt7/8T
	4jRoSzYcTDR6ukJDNhKRvnqPKGW7oZLVRalA/D6V4KMszvTmz3CXJS3MgnKZpEFcV+p0C6oVfV7ct
	q8LkvwM8V8v/TDP6aYv7SaGHOFZsDONnKJJ3DRI4TznTeXnKqrpf+ySH1aYDsVRPQhmGCrbYVANH9
	eG1qB3cKLrEeIDqNTgbXuzZ9dYEKtE8qKIz7QXIiT6WzElZFp0xtE1479WGCNYddJ0ACjgiCylmSm
	RnTp8ix/yT3q9Yj6/CUEU1pMRQ7LP8FVpxKTXyA960OSkkG+TOlSr1cXJFBkyAdl0p3LGSdATPQZX
	leqdRZmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgcN-0000000FtEP-12KA;
	Thu, 10 Dec 2026 16:03:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgcM-0000000FtDd-01XE;
	Thu, 10 Dec 2026 16:03:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D8C344380;
	Thu, 10 Dec 2026 16:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13EF91F0092B;
	Thu, 10 Dec 2026 16:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918617;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mFkUZavI8FW8sSvlO5EPrDY7e2QQ7PAiaHydUmcwx/vgd22RntiVv36hVFfMVPvqk
	 0YFdJaMw+Lhq4BLHc9Mev6tL9eAGh1q8C0g9PfjUF2LuNxtZAhDgLiyDxca/qpPfxe
	 Ha3zOKi6LdY2Pkmhi468Y0Lt7y2Rr3Uq5VeZyYOhXxlGD/39RCFBpNvWAq8vNCeStQ
	 T3JpXiRB4tF9X4ioqp5CxZINEqh8LH3zpzchl5GhAVIqGa1JwrtHgG26YjiLFNIqwp
	 wJArvUO4CQXVHUsXiE6R8z8qck+5ESdLP/TeA2u9U1yu4MqI1A2KPxIj+8FA8myM2B
	 U/NWZMYVcX0cw==
From: netdev-bot+sinfo@kernel.org
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Stephan Gerhold <stephan@gerhold.net>,
 Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
 Liu Haijun <haijun.liu@mediatek.com>,
 Ricardo Martinez <ricardo.martinez@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, netdev@vger.kernel.org,
 linux-remoteproc@vger.kernel.org, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, Sashiko AI <sashiko-bot@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v3] net: wwan: core: don't expose ports before their
 driver is ready
Date: Thu, 10 Dec 2026 16:03:35 +0000
Message-ID: <179691861560.3307.4375938458931876462@kernel.org>
In-Reply-To: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
References: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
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

