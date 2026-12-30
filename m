Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FAF606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 00:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PTH0J2qf;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=bAzPeo1T;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=eBM9YyGr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aXf9Ol0fsmbojICg82UttdvD3WaPApb5qcvEOQQ9ueM=; b=PTH0J2qf1KINZp
	kog2KAF7rumDdNEq5NaBXdQR8AqQzxABfQje3hT91YnEDC4Dy/1qpbAd0HdsVKxekER4JQCzHpwKY
	UFpy/EBXpEw2lu7ksKz+wwak5NbAFfmBPSUFszkAauop+TuZyZufO6gucnpvN/zEOtZZrZ99IfUUO
	sOLnNw6bSLLC/Z8pqo21xePOIzUY5Y7wVwZ2G/MbRXLyTin9dtQW8K4UXGD2GO2XgXTEPL6dhfbqC
	MZ5NUId3UeP+ApXx5eW6yPC/YMOD4/6V7RHa3sunCC5jDfh19FTauZKxh8jjEkgUvBgjLP5kqT8Fr
	kD2cgeOlhN2KXltia8wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihY6-00000004pFJ-1L3F;
	Wed, 30 Dec 2026 00:28:14 +0000
Received: from a27-38.smtp-out.us-west-2.amazonses.com ([54.240.27.38])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihY4-00000004pEp-0lHc;
	Wed, 30 Dec 2026 00:28:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798590490;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:Content-Type:Content-Transfer-Encoding;
	bh=aXf9Ol0fsmbojICg82UttdvD3WaPApb5qcvEOQQ9ueM=;
	b=bAzPeo1TGIw0vaU7cgcC7Oyevevgjw+pzB9wZEOUL2eSuRG1fd67TYIfqc2y3RiY
	1YcaJ1PNPWgxQmMRd+F5RgYF+5kCcoyDcoeqWDrxoxgVXEMDlqE4FIRL0YalxlDbc0h
	3FcJSFlVUwPok3m2TdhyggXiNzwRftnpcedGcJb8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798590490;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=aXf9Ol0fsmbojICg82UttdvD3WaPApb5qcvEOQQ9ueM=;
	b=eBM9YyGrs25CyMGXUkbyw0+nExxLECbcTcMCiwYMHf70c/hB/SQCIwqobquk+KbC
	IM4C6lnpu0hWWnCp7FhmSh3p62VfFz7ydzNiGUyRj9UaUjkT7fNo49Ut0hY+97W0yxR
	Xb5NxgyclS8JoCKhXdmSVGnOfvrzDAuzgA06wxYc=
X-Virus-Scanned: Debian amavis at 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 00:28:10 +0000
From: lewis@retsim.com
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
	Jassi Brar <jassisinghbrar@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
	linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] mailbox: mtk-gpueb: fix rx_status race and noirq
 suspend IRQ
In-Reply-To: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
References: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
User-Agent: Roundcube Webmail
Message-ID: <010101a2c458e737-bbd0c3d8-31bc-4b90-9880-a84e72c09c63-000000@us-west-2.amazonses.com>
X-Sender: lewis@retsim.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2026.12.30-54.240.27.38
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_162812_284891_7006626F 
X-CRM114-Status: UNSURE (   5.53  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Adding Venkat at the right address. I had the wrong one on Cc when I
sent this, sorry about that.

Venkat, patch 2 overlaps with the irq_no_suspend flag in your MT6983
mailbox patch. Mine passes IRQF_NO_SUSPEND unconditionally, since MT8196
needs it too, so you could drop the flag if this goes in first. The full
series is here:

https://lore.kernel.org/all/20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com/

Thanks,
Lewis

