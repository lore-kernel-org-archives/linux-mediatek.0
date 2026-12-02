Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B67606A334
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 21:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tYYTWlBZ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M0U4xx+J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GsmGbmJPew5SecC63k+DoEhazxiWTuecyCYXXRWIJEw=; b=tYYTWlBZXCNZVLSLNSSzYh0dUf
	ORInpJtZVNsbHFpo8zIrtSGIibZlF8AIWgkBSQ3eX4Fo4herOQYR20OHnNK7AJXKpMTxpbqHKAVOL
	sn7UWe8taeH3hp5ch2XiM6dyC01ThHgCcCg5ro2ISs6mXITN+RqSod2xjd41m7+Yw/fCZVq2pkz8V
	BwO/ldjZFYxeps6TwOwUX4PAsXahqtT5Bb4IQ0uWGCL3Nn9JXLAj5DdJZrv3AMk5wo67oenLHbSmS
	2AqJLgawIGTsYstQEZG/LexhmmaiS6KB32VwIdy6OV07fdlzNn7tRtiQezbAxl4QqHIAbqIqSUe8Z
	sdlCHjkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsBJ-0000000Cs1B-1Ibg;
	Wed, 02 Dec 2026 21:48:05 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsBG-0000000CrzT-1dQX;
	Wed, 02 Dec 2026 21:48:03 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 969DDC01339;
	Wed,  2 Dec 2026 21:48:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 75BA86075F;
	Wed,  2 Dec 2026 21:48:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D57BB11EA1DEC;
	Wed, 02 Dec 2026 22:47:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248075; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=GsmGbmJPew5SecC63k+DoEhazxiWTuecyCYXXRWIJEw=;
	b=M0U4xx+J122TH745fo5vm5opP95wZhm2//41kr56dW/Px5O4zAfansimRHArsxaY9W9f9A
	h4Fih9DIkZjHVc8wHRzlWslxUlDlIUZNx4Rvwaodt2rFSBIFBZ+E1JuacVP/IN30L1bQdB
	Di8LPXqY9rkvfd88SgXdoxz2Wd2agLQdJYwxiVxTEWs/Um/2EpxEJuJzl9fHbsZlz6gASU
	ery/R1syk0TpY789C86tPdlVP04i9hoBf5tixygRbIfxqJpiBGf79JCp6PRQDz3951LJQB
	zD/9yMoHwYwS7397HDLqDf0PXbeu+Q1kUkXaWjHl+3WuIVMDp/XfPMwc9uAMcQ==
Date: Wed, 2 Dec 2026 22:47:53 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Defa Li <defa.li@mediatek.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, wsd_upstream@mediatek.com,
	mingchang.jia@mediatek.com, yuhan.wei@mediatek.com,
	hao.lin@mediatek.com
Subject: Re: [PATCH] i3c: master: Set I2C client for dynamically attached
 devices
Message-ID: <179624804544.682275.3226740713159217907.b4-ty@b4>
References: <20261106055637.563626-1-defa.li@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106055637.563626-1-defa.li@mediatek.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_134802_570577_45B51836 
X-CRM114-Status: UNSURE (   7.66  )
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

On Fri, 06 Nov 2026 13:56:10 +0800, Defa Li wrote:
> The I2C attach callback allocates a descriptor for clients added after
> the adapter is registered. Store the client in the descriptor after
> attaching it, matching the setup used for board-info devices.

Applied, thanks!

[1/1] i3c: master: Set I2C client for dynamically attached devices
      https://git.kernel.org/i3c/c/467157f2f5ba

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

