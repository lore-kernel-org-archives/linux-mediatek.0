Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637BA606A338
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 21:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZqB9TBFk;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UP77uiNu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0g9G6ee0XMc3eMt6MjaqQAHBKJPxGwzF9cwdXRsfyQU=; b=ZqB9TBFk/gWXkweQvbMixBgSZc
	aaXA7ZIZ4KvB2sCKvUV1KHGPvEjXz+0PnK/meYvsBJa62tN3HLKFATFLz8VIz+pW5KDH3fSZY6xTv
	rGFzp11HmUrs9sETTv7mvOa4pd8XbTZze2RRMo1RX67nb8UHIbMXmITbkui1PNcTkzbWbgeFsQsGt
	ORR4Z9+LUgyRoj2UIO8xiUcjUDF5ab5h48+R0v8qjIC3lAVTStPXCDePmRu1dMw7ZYSN3e5KbpWCh
	l/A7JK1gILlXVuCiU1yeftKOr8ubBlPog5sNkjyCLNbDKjwWbeHs8F6rJ6gDWUxPgMv4YVt1zwUhr
	HkGKf8tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsB4-0000000Cru9-2Wbv;
	Wed, 02 Dec 2026 21:47:50 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsB1-0000000Crt2-2YUo
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 21:47:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DA7B84E41850;
	Wed,  2 Dec 2026 21:47:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8FC3B6075F;
	Wed,  2 Dec 2026 21:47:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E90C011EA1C0D;
	Wed, 02 Dec 2026 22:47:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248060; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=0g9G6ee0XMc3eMt6MjaqQAHBKJPxGwzF9cwdXRsfyQU=;
	b=UP77uiNu/fd0LBQ5c/PsbuZ5KeoorptFcmweZ6pU+W6FITfkKiiDfAfql3pwEooqpygUEv
	DHoi6BI9YNS0txrxpFlCMS6sjruRnYGkYoQeNcBOuFzEWevAhr7fltqxR5a8P/GyCFbkXV
	2puLcpMFeyX+bcVbUlyTqarxac7a8rIpUU64xXhEPkp6BEvi9+GGuUOSkQaRHYrfeEbDcj
	YHVyZnQlq0TpabmLUAb5AvCwfEFA4koU+ioG0TxPTdIBCNq8syROi4ccBimNKJcrXWAvL2
	FM59l78DF1VKwcOlgb7k0fRSl4wHXDGkDXHZcQRak4wUnGaudfuCbkSvc0M4bw==
Date: Wed, 2 Dec 2026 22:47:36 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Defa Li <defa.li@mediatek.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, wsd_upstream@mediatek.com,
	mingchang.jia@mediatek.com, yuhan.wei@mediatek.com,
	hao.lin@mediatek.com
Subject: Re: [PATCH] i3c: master: Disable slave events before RSTDAA
Message-ID: <179624804545.682275.2979161056608462752.b4-ty@b4>
References: <20261106062236.564607-1-defa.li@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106062236.564607-1-defa.li@mediatek.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_134747_788971_E30B37DF 
X-CRM114-Status: UNSURE (   7.31  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 06 Nov 2026 14:22:10 +0800, Defa Li wrote:
> Bus initialization sends RSTDAA before disabling slave events. A hot-join
> or other slave event may occur after RSTDAA and interfere with the
> following DISEC command or the remaining initialization.
> 
> Send broadcast DISEC before RSTDAA to disable SIR, master request, and
> hot-join events before resetting dynamic addresses. This prevents slave
> events from disrupting bus initialization.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: Disable slave events before RSTDAA
      https://git.kernel.org/i3c/c/32fb252ec333

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

