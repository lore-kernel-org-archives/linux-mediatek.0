Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11A7606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sudgN6Q3;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=XYDj9MQU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sQ2ayy5N7y6npap+6Q3y9BfWgfDf+Y00uS3xLZNPGnM=; b=sudgN6Q3wtZMiN
	4BcpF4VRKuFxdRNj1520q2JOgOmeKKC1lgkG+49QX4q1sLb8b41SN1CNHvFjMbTJAKl044q7SGw3D
	ga18PuGb2fA/e6yjBmwUlGtSilcsO9Ao20IjeXBUzCzJPWNuK9yRRCayoccbDrG2BN51YWq92vIBu
	Tieo83aZKBH1vMYV8D9fSSmGO5torb0RRzctlVW47XYrhftAcfH66/guu1LrIwmFnMhVwQhTwbtpz
	f+gSk6n9h+b/AlNqs2oJAzoFuADvVCchZttI4JjEfzlROQqeIwWwha7YEmuxouAQ96Xrv0QyoyBh7
	zx0845hn82BPpD5ZHwGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdTY-00000008961-03r7;
	Mon, 21 Dec 2026 13:30:54 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdTK-0000000892I-3qQd
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:30:51 +0000
Received: from localhost.localdomain (unknown [113.81.84.235])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b40f651;
	Mon, 21 Dec 2026 21:30:21 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Yaohan Li <shunsheng1218@gmail.com>
Cc: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: mediatek: vcodec: avoid dereferencing unvalidated vpu pointers in IPI handlers
Date: Mon, 21 Dec 2026 21:30:20 +0800
Message-ID: <20261221133020.37431-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179757860666.3168229.969475411157155499@gmail.com>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn> <179757860666.3168229.969475411157155499@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa298cbc61d03a1kunm2e987291fd1c5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDThlMVh4dSUMeTk1ISE9OT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSkhVQ0pVQ09VSUhOWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=XYDj9MQUjR9/CqOar9NXPmyow26VV27Rx72xjfm3xwir8faq4/B5ShiINxaXWzRp1K0OaBEWKFVsd08ePNhp9lm+TzT9fzkPAtOPwHWQPct/9GORocADzHU+XKHhGhKlzXstQ/RrDYhnxAJw8BMEqjq6UwhsADqwivaE4b9wYvM=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=sQ2ayy5N7y6npap+6Q3y9BfWgfDf+Y00uS3xLZNPGnM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_053043_353949_A7035ABB 
X-CRM114-Status: UNSURE (   5.37  )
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yaohan,

Thanks for checking the series and holding off on sending a duplicate!

To keep this fix minimal and easy to backport to stable trees, I would
prefer keeping v1 focused on the immediate unvalidated-pointer
dereferences and common header length check in the IPI handlers. Please
feel free to post a follow-up series on top to address the ctx->vpu_inst
init/deinit lifetime synchronization and ratelimited logging.

One small hardware ABI note if you also add per-msg_id payload length
checks in your follow-up: older MT8173 VPU firmware omits
vdec_abi_version and inst_id in vdec_vpu_ipi_init_ack (20 bytes), and
SCP ABI v1 omits inst_id (24 bytes), whereas 64-bit trailing padding
makes sizeof(struct vdec_vpu_ipi_init_ack) 32 bytes, so per-ABI
offsetofend() bounds are needed rather than sizeof().

Best regards,
Juntao Hu

