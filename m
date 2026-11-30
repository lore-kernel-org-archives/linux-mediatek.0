Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12952606A320
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 18:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RpmBgZAm;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=UL34Cs4D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=illm+6vqjdsoofhCL6iI549PzBaeafsJTYue0ZXC0lo=; b=RpmBgZAmtqkghh
	v7liHJnFoukjpvTnPLQvKUr2a+Fr6aorg1Tm4MQ1+30nSCtFeoBZS89jwuX+cNUm/ozI5n8JJ8pHz
	ec7pRa0m+bg/UfteHrYPI9Q9rcxDgzuZDjR6F5kIxR8bsnR8abmmINyMK/x+FMdSgkGLjUwHS5wIV
	m1nGDO37k4Q1X6CpUpGV/ReDlwFz8F598uFoEBnw86Ecq04wFJaEM1eT6dmg2ysF+soS5fQhsdln6
	DTVssi5Y2ESJUjYMonDoJ9UwybwqEUfutA/OK8LItfVjDAJtqI+ZtzHvQWnK8GzweR+5P9UXfb2ff
	Ad5nkC1PgCtS1OKxGQ8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6BE-00000005dtl-2pR4;
	Mon, 30 Nov 2026 18:32:48 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69j-00000005cq6-29c8;
	Mon, 30 Nov 2026 18:31:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063473;
	bh=F2JJPADheEZQgglyoCrbBsrAEiD30P+7PeeRgmg37G8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UL34Cs4Dr5sR1DW4jVc3e9Z3eqYrbjsN9yeMEFUPkERCysZsaIKRG3BgMC1Q5FwDa
	 zN2v9+bfXfMlLjhQeWLspFVZof+sbf6hBLdD1qoMNJpQvM0jTGcZWFQfZZmflJn9CJ
	 vtFl4L9kF5IwR52ikJPLLQmiE4NparKWdmwXOhRiLL8mAV0WvsZD2vf3lowbgyjWd5
	 ACKNXvxHk8ZGj9JlmT1pN6AmyFxb1bQdvvMGmQ/C1GUqFFcUgFRXMEvU7fLBTlYfT7
	 /fe60TOrnQ5aRwULYqc1dirEIDZsu0ZKqQxW47Kjy9eb5IUDjuu2hobDfGO2KPJ9l5
	 kdNQDSsza+7xA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4918917E0048;
	Mon, 30 Nov 2026 19:31:11 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>
Subject: Re: [PATCH v2] media: mediatek: vcodec: Initialize context lock before firmware setup
Date: Mon, 30 Nov 2026 13:29:47 -0500
Message-ID: <179606297697.348956.695998028656727162.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261008121434.946927-1-runyu.xiao@seu.edu.cn>
References: <20260830144827.2701887-1-runyu.xiao@seu.edu.cn> <20261008121434.946927-1-runyu.xiao@seu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103115_765274_14507AF3 
X-CRM114-Status: UNSURE (   8.35  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 08 Oct 2026 20:14:34 +0800, Runyu Xiao wrote:
> The normal encoder open path cannot take dev_ctx_lock before
> video_register_device(), but there is another path during probe.
> 
> On VPU-backed devices, mtk_vcodec_probe() selects firmware before it
> initializes dev_ctx_lock. VPU firmware setup registers the encoder watchdog
> callback during this selection. A watchdog timeout on the shared VPU
> queues reset work, which invokes the registered callbacks. If it runs
> before spin_lock_init(), the encoder callback takes the uninitialized lock.
> 
> [...]

Applied, thanks!

[1/1] media: mediatek: vcodec: Initialize context lock before firmware setup
      commit: 93370ecf52465e942df9199b06c5b283eed6b30f

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

