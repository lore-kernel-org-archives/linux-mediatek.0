Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5479606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 18:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KUddSOB5;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LPuJfeG1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FGR2o3Z9kpXPCwAv1iC4Ijt4E2JNVrNgHiVoVefsa+A=; b=KUddSOB5xH7sWR
	hY/1CDY9Bj8DmnGkmL0LOkPzkQJTF8o5krHO9DPAYcQKfH3rOhioIGkCaBqbw7lubBJTXyjQELxzU
	eXT71UbRvDbsUvGDOtuq8kOVhYCwpi3iBDm4OGcX/rHjZ9EKc9WVRzj0lWjmRiN/rESVWCsASrfOa
	6SB+03bnqwEp9YTuCNQcgu4idFhaml+fPV6BTO2k1bKSXIp66dOBo5zU4GfNV93FlsKmI5MAD1FAW
	KAQ02rkFuX3MfRX9Cy2gcZL3RwgYacvsAw7ahd8mYKqE+Xv+XDGFLiEb1ksoyToGebbiTR+u66BHs
	X0BnyRiW1rjEYLdt03Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6BE-00000005dt1-1bXO;
	Mon, 30 Nov 2026 18:32:48 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69g-00000005cq1-3slc;
	Mon, 30 Nov 2026 18:31:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063470;
	bh=768EDUALUK9aGm7lk8fNKtS4sglYfqzM+ddw3TzfBLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LPuJfeG1xDE3WCqjXjVr+txIxH7xTzDJwkYEhXLwoRWTgqTqqDFkoGZnKVNTDqMi2
	 D/IOv9/n++8IOO8cCKZGsmet+8fvSxsBWXhio08QlmiXKQW/Cby5NLZfVLthWbWSgE
	 fxvD5GThPssxg9xz9xLE2Itd9xEPjHiPv4Pw+w6PCOQlQmLxbQtVZQ0W3pE/wGqkff
	 v3KKS8uatikaGYwAUiZZ/B5XxbUtQdvH7EDHOkUvA6XDPeec2acjl7lpUaFlw2ItS9
	 xXQdoFqUwl0epbZdB58InuqLHkQ4VLObqYVDcsbJMDKCvvQ68VHeGVLo720VLQs4a2
	 t30FHgz5xCVow==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3554B17E0A80;
	Mon, 30 Nov 2026 19:31:08 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Allen-KH Cheng <allen-kh.cheng@mediatek.com>,
	"Rob Herring (Arm)" <robh@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Kyrie Wu <kyrie.wu@mediatek.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] media: dt-bindings: mediatek,vcodec-subdev-decoder: Fix child node if/then schemas
Date: Mon, 30 Nov 2026 13:29:46 -0500
Message-ID: <179606297696.348956.15118561277682083952.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019212431.4109371-1-robh@kernel.org>
References: <20261019212431.4109371-1-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103114_656860_38C0E077 
X-CRM114-Status: GOOD (  10.29  )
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


On Mon, 19 Oct 2026 16:24:29 -0500, Rob Herring (Arm) wrote:
> The if/then schemas in mediatek,vcodec-subdev-decoder are all at the
> wrong level as they apply to child nodes. The clock-names schemas
> applies to the parent node, but the clock-names properties are in the
> child nodes. Move the clock-names definitions to the child node
> clock-names property. This exposes that the MT8186 clocks are not
> documented, so add them as well.
> 
> [...]

Applied, thanks!

[1/1] media: dt-bindings: mediatek,vcodec-subdev-decoder: Fix child node if/then schemas
      commit: b6599d5ae021b8a6de3ebc7da338fdcdb3688aa3

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

