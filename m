Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA27606A685
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 04:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RCppoVf0;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=t4c+kdDH;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=qbH4LrlU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EnTFnVJIWN5CNYmymGEqp70R63yTKfFWSwvlx0iW8f8=; b=RCppoVf02CzsIE
	RNtm/ePaKiSDD3UOi9q3bpH4ha/NKGWiH0v33wnK4OWj0SFvS5+aVfiIbXZJ06vXZAIkvPxQmNG0S
	l+0PQXNuqiX1Gk73YbMv7jmgCKawOZcPjZAAwu6HzOvYmsma8GeVtB1HSplIeTKSnakRVjF6MeP0I
	eW+aHeBVbhFXDOPyILimjH1/Tszwz+1XL1xn9okrUmMPs3068OQ69piPC1lVMFgvbH+QFIkCSOZeK
	zEhg+LGvXobyKbfmFTI9tHVTplD1rKKHuRelI0kQDGO2FJOeNIzuZgY3r8HqVIiTEi8jVleBsEp5Z
	jzQmNHmQFdRtpN6wbeJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUZ0-00000000sow-0gdh;
	Fri, 01 Jan 2027 04:48:26 +0000
Received: from a27-123.smtp-out.us-west-2.amazonses.com ([54.240.27.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUYx-00000000snQ-0Taj
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 04:48:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798778900;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nNTATP3v/3JMZTh6JGu0oC7mjUhAorCrtsdlyor3Vgw=;
	b=t4c+kdDHGuQuDOl0jAwFocRA/Klr+DeSx9pp4KAcMBZXf5dIC+TFghCaeEAfXIec
	aYtZiBkSLkngYF6RSsQahDl503qsPyOcSSdiDDFJ5DmUv9U735YonbWrWJt0WXuDhsq
	F7wX+LTNR1oj5p+ilszYWMZjW3SS6uiCPDOWQ4Lc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798778900;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=nNTATP3v/3JMZTh6JGu0oC7mjUhAorCrtsdlyor3Vgw=;
	b=qbH4LrlUEZcLtUORKacTsbRQ6pbDok3/Zsn8YGUp+6OSXijuQUOH4UMTZokiAL/m
	p884BB7kJkpMfdLjp/sTut7x6XvumUiDO/tR5ovTSuoh4jQbFFgiQThIDhySetNNFkb
	DbffE9MsTXOcAojrE2Bs5MR1w0r3gG9C+/TGUGVo=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>
Cc: Lewis Lakerink <lewis@retsim.com>, Yaohan Li <shunsheng1218@gmail.com>, 
	Tiffany Lin <tiffany.lin@mediatek.com>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
	Yunfei Dong <yunfei.dong@mediatek.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] media: mediatek: vcodec: encoder: avoid dereferencing invalid vpu in IPI handler
Date: Fri, 1 Jan 2027 04:48:20 +0000
Message-ID: <010101a2cf93d0e7-90a77d1e-8213-4be2-8893-c97dd3351db7-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20261209192802.65789-3-hujt25@mail2.sysu.edu.cn>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn> <20261209192802.65789-3-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.123
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_204823_186299_92AFCF63 
X-CRM114-Status: GOOD (  10.38  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 03:28:02 +0800, Juntao Hu wrote:
> A malicious or corrupted SCP/VPU firmware returning an invalid venc_inst
> therefore triggers an arbitrary-address dereference and kernel panic in
> IPI context.

Hi Juntao,

Thanks for fixing this. I've hit it on real hardware, and the firmware
hadn't done anything wrong. It was a late ack for an encoder that had
already been freed, after I killed ffmpeg while it was encoding:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000009
  pc : vpu_enc_ipi_handler+0x168/0x30c [mtk_vcodec_enc]

The message was VPU_IPIMSG_ENC_DEINIT_DONE, so the msg_id was valid. The
instance check failed as it should, and then the handler crashed reading
vpu->ctx->dev to print the error.

This was on an MT8196 Chromebook running v7.4 with out-of-tree patches
that add the VCP support, but they don't change vpu_enc_ipi_handler(). I
haven't tested your patch. Since that crash I've been using a similar
local change that also returns early when the check fails. My change has
the same gaps that Yaohan pointed out earlier in this thread.

The driver had stopped waiting for the ack because of a separate bug in
Kyrie Wu's MT8196 decoder series, and I've replied on that thread:

https://lore.kernel.org/linux-media/20261219093423.2468448-3-kyrie.wu@mediatek.com/

It might be worth mentioning in the commit message that a late ack is
enough to trigger this.

Thanks,
Lewis

