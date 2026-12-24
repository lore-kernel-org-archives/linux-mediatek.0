Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AB9606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 18:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nsz560C8;
	dkim=pass (2048-bit key) header.d=public-files.de header.i=frank-w@public-files.de header.a=rsa-sha256 header.s=s31663417 header.b=i3uY1DeE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:References:In-Reply-To:Subject:CC:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g0kgsq0p5XBJOF50ox6mDUi+yYy4rN62p4Dp++GCWOU=; b=nsz560C8OpLRiq
	kQjSupBRgd3P5LMm9g91HreLWbGRYKwFmHhCDnepQfKfINvsylQ6bDM4HHi3rwzMS3TDOWe9KgHKn
	kJnhl7wYOPTUWRmSzLVW57jL1sedI7F9fBRyqhL9YWAjQJnAOjul426BJsVFZjLFM7BTLKADzeB+S
	1uudgKaudWoGNAp2I/8lWvBLSRCRZ+mfyJIEEp8aiCwVf/Dy1DHh5zcFOF3rnlVClPPxGYE1ntx9n
	P5ic20zmUQVmO+HmAMH/poyl21DxdYSOvNxHjUGzRmYjV222ws+luMoqv/ELuq9dTcEL1MNxzCWZ0
	7y/2VIZk1Fjuc3YiWmpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgo0O-0000000FdkB-3QK9;
	Thu, 24 Dec 2026 18:57:36 +0000
Received: from mout.gmx.net ([212.227.15.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgo0M-0000000Fdjc-2khW
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 18:57:36 +0000
DKIM2-Signature: i=1; m=1; t=1798138653;
 mf=PGZyYW5rLXdAcHVibGljLWZpbGVzLmRlPg==;
 rt=PGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5vcmc+;
 d=public-files.de;
 s=s31663417:rsa-sha256:G0i9+lcfYst5333HXfyS4hTXl5HG
   8KasqPoWPDcfAru74o5aLiRn0rqYoJwyj+L+n86hMwjsfhlmF9a2B5e3DF4BYP4XsctpidpC90+
   d94O0beSn/ivodB9Qp8jfuAIUqJj1YkN+VNkerqdrCyyluxim9oyUnx2cXcdn4fy7M8W9NeXRZr
   jmx0vaHS9aT5AWLgmJNhQxmga5sw80icx47mpssOymjpF02eSufx9SxDgSSp6kMGJPL+khfsNhV
   shFe009w9//3g9LnwddhboImwp4oYrRKplrMp2RpH/9z4mdkq8JjML4ADkgMUx/MyGxApFCc1wg
   K5X5wna3KcwC1A==;
Message-Instance: m=1;
 h=sha256:
   1gI0Y4yFTc5u6ZH41KoSs2qJ8GtjJA+lZEe2V0yseiA=:
   NbOiUo7330UMJeIUBk7PjuX50OdZ451bfH1zEDjHVXI=,
  sha512:
   99ki3qe7fNE7iVKMao1/wTesR14c4Fdd9UYH0LfprTWKp2jfDGtOKuDF8Ds7fF8OLQe+g7ekztSEYvx2O88SpQ==:
   GmeO14z7JyBIbyKqU+M6xdA1o9YhVXiJZRAi612IcFJjwDguJ+l7elHj7cSqJ1Dw/gE8Yn/oX/bjeA13HSWUow==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=public-files.de;
	s=s31663417; t=1798138617; x=1798743417; i=frank-w@public-files.de;
	bh=g0kgsq0p5XBJOF50ox6mDUi+yYy4rN62p4Dp++GCWOU=;
	h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=i3uY1DeEJ7WtVjSs3BL88pqmKWCK4xzgvMJqtFpqgTOjeX73dX/eb2MrodJNfAz1
	 xb9yzpe0B/akcx3Aai6ZzxD3c9oAIIK+SajBhH9+e3za9j6ma+cxNOintvXaHJ33N
	 6BJ8YGcn4HT3V2byqsd87jqP1HhtrzFS3bEan/N4cf6eJraFumWon6k5KDe/LRvs5
	 spML+sZG0K4I3AWy7OnT5mq5NTAljXk0xOIM/RM3tNc/l3HS4SsSbONmn1JpMA6sd
	 rZPsr3oX9yxbRG8fWZMVl9fsqUevMfZx+sG1KqEbdG7BUxbJPHau4AkCMQ46gOmJo
	 sk7Mn7vHzBeDNfxRNA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MeCpR-1yFJnj17d1-00cadG; Thu, 24
 Dec 2026 19:56:56 +0100
Date: Thu, 24 Dec 2026 19:55:13 +0100
From: Frank Wunderlich <frank-w@public-files.de>
To: Sandeep Haemoon <sandeeph@loljews.com>, netdev@vger.kernel.org
CC: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Russell King <linux@armlinux.org.uk>, Daniel Golle <daniel@makrotopia.org>,
 Mason Chang <mason-cw.chang@mediatek.com>,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_net-next_v10_0/2=5D_net=3A_ether?=
 =?US-ASCII?Q?net=3A_mtk=5Feth=5Fsoc=3A_9K_jumbo_frame_support?=
User-Agent: K-9 Mail for Android
In-Reply-To: <patch-c389a2c7359fa031d97b153db89af4c8@loljews.com>
References: <patch-c389a2c7359fa031d97b153db89af4c8@loljews.com>
Message-ID: <5ECDAC31-D6D9-4780-8617-94C680847707@public-files.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ym26fcuYTZzHSldtKDJb9v/xTIE5dhktI2Q/5bJdnf9Wq39ncZM
 h+kf2EiT/M3I6GLzxhPeY+YljvqaA+kc6ThqpixU+9lskWAiicczce00LfnbZYLFNM9W4kv
 Rii5Jlt9EDoyRvQes50jzL4DRE2v5lLGTx/3R/pc77KNRMwtqsPHuJhWcHg5VaGCNrWf3tk
 YjbUJx32+XuEGYhB3xhQA==
UI-OutboundReport: notjunk:1;M01:P0:up6mYNLIxt4=;XpCiW9xIDaCti+jFg+ybpqNtfT8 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 zMhHFTxFEyowuxgMoRLuQJ6K9obA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_105734_975012_49365FDE 
X-CRM114-Status: UNSURE (   9.03  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 18=2E Dezember 2026 03:52:24 MEZ schrieb Sandeep Haemoon <sandeeph@lolje=
ws=2Ecom>:

>This work is a forward-port of the MediaTek downstream jumbo work:
>Mason Chang's "change default rx buffer length" and "add 9k jumbo
>frame support" (MediaTek OpenWrt feed 999-eth-30/31, carried in
>frank-w/BPI-Router-Linux), plus Frank Wunderlich's "try to fix crash
>the right way"=2E  The runtime reallocation of Mason's "dynamic rx
>buffer adjustment" (feed 999-eth-33) is not included and will be sent
>separately=2E  Attribution is prose plus Link: tags: Co-developed-by
>requires the original authors' own Signed-off-by lines, which we do
>not have, and the port diverges from the downstream implementation
>(2K buffer floor, per-ring pool gate, the -EBUSY rule, the XDP checks
>and the truesize fix are not in the downstream patches)=2E
>
Hi

Thank you for working on this=2E If i understand it correctly your series =
has still the problem,that the mac must be put down to increase MTU,right? =
I added a patch from Mihai Ordean to fix this in my 7=2E3-jumbo branch=2E

The RFB is the smallest issue :)

regards Frank

