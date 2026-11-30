Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E037A606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 18:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b4U8uFhV;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=U4+9n5gw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2Mq4C/Rsh0VFfIvc/WKLPgzk2Mf42pX4nTk8cQaccT4=; b=b4U8uFhVlCzwZe
	4NvJG1pny6GONG+v/WU3GlMH9N5fwWcUND+bllHCujU/JqglkxT+UsbQ91yoZEe1jvWPf31KDbmUx
	2JV/bx/OfcqG+dNC5IE3Yo6tAAinWBRYbQVNeYywG9yUxUqIQ+/B98Iirh0nwMn+8JqPl5V3Q5uY6
	AHqVUEdKhbv3n+DfLNv8Us125FHjFbznWAhMMUux3zI+POSjT+9VMzuTHE4qEKL2Dr/1hhmxgfUTO
	W3xBsn5jL2baUU/+8qzt2ycTb/P9jOUNvxaHVrOgmYxOOyGRE7keBFL397x+RQAAau4W6xxjFzuuA
	YGYpkGsIfEvb/FtiW1iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6CN-00000005eir-2ZwG;
	Mon, 30 Nov 2026 18:33:59 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69u-00000005d0s-1VCG;
	Mon, 30 Nov 2026 18:31:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063484;
	bh=qUifrTLVfAA2mRvdw5mGOyByldcQk7K7gz0Trf2hqzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U4+9n5gw1G1JjN66auBgQ1kvWoBA2lBxekDpkFMOdWqfwFZ7M36F8Lpelp71EQqMe
	 kFLPdDB4jqJzBllojwZ+jzvFB57eXNE29bqG4bQWa6ORjGwN8SDxR8qOZsWd4rxcsU
	 RoJX2n4StHL91VDch19JjMWx1VBGHuf3Zc3GeOjZ21nemiTNlN0uGF/nWK0lWLZbTQ
	 Lnmfg4LibGP0MzRpBt9xKF+ayHbAfSbt7tr6d9H0k+zlWNX6iJV1IOMpzsqy8kFxbp
	 dJv6+fyhR5IyHPymR8v0fxqB9jF9vDiFkQvFdDcSsdyVuL0oMuN+uStI/Eau4OBOML
	 xzEF0aqmd+Tow==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 721AE17E0B36;
	Mon, 30 Nov 2026 19:31:22 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Jiale Yao <yaojiale02@163.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: mediatek: vcodec: NUL-terminate debugfs input
Date: Mon, 30 Nov 2026 13:29:52 -0500
Message-ID: <179606297698.348956.2317691960753731649.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261029053024.2526059-1-yaojiale02@163.com>
References: <20261029053024.2526059-1-yaojiale02@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103126_578403_CC23C50C 
X-CRM114-Status: UNSURE (   8.55  )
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


On Thu, 29 Oct 2026 13:30:23 +0800, Jiale Yao wrote:
> mtk_vdec_dbgfs_write() allows userspace to overwrite every byte in the
> persistent debugfs buffer. The read handler later searches that buffer with
> strstr(), which can read past its end when no NUL remains.
> 
> Reserve one byte and terminate the copied input at the updated file
> position before releasing the debugfs lock.
> 
> [...]

Applied, thanks!

[1/1] media: mediatek: vcodec: NUL-terminate debugfs input
      commit: 4e17155a121b7073e38dca501d0b6792bd6b90df

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

