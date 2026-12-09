Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2044D606A334
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 12:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wtLE/tfu;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=h1+Ko/gV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w02h1ROQrIMvEI3+oTyHFLzpRqZwh4Lm3ZBGGbWVaXA=; b=wtLE/tfuIOB0fE
	Hi49TM7ks3ZA9NpLqTyBiGqjX/y2JTSdhU6BIgf/o99Yj17PYidVlNXruV3xlIlBbahT0BEa/yT8Y
	5weCNDdRrvInaJv1pKaWjVSs/cs8I+qGEoejDWX5VZi5MKATlPo0RGfoWs94zj0tm+2ZicgKQIDs3
	ImSKL+NEokeWMUJ9Xcv4MYiV6zS+mWvAdUpPCsTVNtfcVtKJltZGZyW16dRyQLt3o1Hp6y7DsNzOr
	W4FE5/5U9/NmZlWoPcMJNZnAOFlo4mDEmTxrw/zmuW0VkVN+D0gwOaUy1RVLghLsyNNQ45/BY4vFr
	Xm9p079lICt122NYOMPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGcF-0000000Bxqu-3dkO;
	Wed, 09 Dec 2026 12:17:47 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGcC-0000000BxqO-2SCR;
	Wed, 09 Dec 2026 12:17:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796818661;
	bh=j0CebIXl8JW+DWKXr4lbUPHyAwBIiXSi1OxC9uX5TxA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=h1+Ko/gVx8Q3/A4zFLrs6xA1s3pJPD2pf1e3nmRofOK1DDw5qIDzy7uBjd0pnZVuY
	 BPK1C7pTZVfa5JxR/9qbZvFky7IqchiNXi1STKoG/N0KcjxpZQRZqqAvuW98pvRc5C
	 lSUNUx/tjQJUZIQ4w8vRkkY/HbivhYgunSmnt1cRFKa5wtyRnA3c8wcCEHGcS2xo8d
	 yTn8mpatnGQ2lYZsy+nKXKsVGA57eWDa8bhCDCVtqLnBJuwWJCBb+bXAFMgjyeaXuz
	 M0pElY8oyJXt9D51K5saMdvlHyqLr8iHIZ0WX++lINAxajkcRA8+2znPlGNLExqOmc
	 d3DfnIpsBgb5A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1E75617E0183;
	Wed, 09 Dec 2026 13:17:41 +0100 (CET)
Message-ID: <218ea0d6-e59d-4d32-ba08-24d4ec9c2ef1@collabora.com>
Date: Wed, 9 Dec 2026 13:17:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
To: congcong.yao@mediatek.com, Yong Wu <yong.wu@mediatek.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041744_825734_C32A3231 
X-CRM114-Status: UNSURE (   5.99  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:41, Congcong Yao via B4 Relay wrote:
> From: Congcong Yao <congcong.yao@mediatek.com>
> 
> The MT8189 memory port binding assigns IDs 0 through 12 to its
> 13 SMI LARBs, while the OSTD table uses physical LARB numbers.
> Index the OSTD table by the binding IDs so that each LARB gets
> its own settings.
> 
> Signed-off-by: Congcong Yao <congcong.yao@mediatek.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


