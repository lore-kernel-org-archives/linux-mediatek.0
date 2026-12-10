Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6090606A68A
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U2dGSavf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmMtO8fD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ufmUNtuObiEzr1nmRfc7sP+nhxG9CQdpK4ZanFWJeJk=; b=U2dGSavfFD0Dcr
	2tH7hg0ERzqtOxteUecNCHq7/iFA1LG8ob5qW3DJVdIAkCEunls6J7r/B8aFIgOqLFCljBV2E3PWF
	3YMc9Rr4Vkq35/jdI+5vp/LW1EgJ/A2sNBBHzolhlH7lsY6oj2yrvjFhjIKSaE6TCXCyPSpA31++q
	UuEYuv0ZHuCIe6RuN/em4M45flbZ5FyElPOOe2l4EbwxcQKNMGXgCW2Cw5t2Wibsbviv8wDvLdEBm
	3UqFmeKJG9ac5HC+ZBVQ2cAmR1Qyuo4mvYdpUnS4I47QMRPZLyLec7o1pb4Y+ztDBVTLhv/FobyJM
	7G82n+b4KHuLWOdNW07A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbekn-0000000FNVO-1psE;
	Thu, 10 Dec 2026 14:04:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbekm-0000000FNV2-0YYq;
	Thu, 10 Dec 2026 14:04:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 528DE62599;
	Thu, 10 Dec 2026 14:04:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AFE01F00936;
	Thu, 10 Dec 2026 14:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911451;
	bh=ufmUNtuObiEzr1nmRfc7sP+nhxG9CQdpK4ZanFWJeJk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YmMtO8fDlqTR088kUEe/TVwFrBadN5kWsBvx7VwXfNFVxXcZ6PJFpgmApudzc7cNB
	 1aDJeGZnBOiodUPy+QYzLhoo4XnC6LXLSu+dy6qBovRzJYp30WrFrZ2+QSd8T0Cbc7
	 alp7m5ub5wujYSbKtLCMLzU9JuAf7ZMxvwAF4Usdw/UdvM8OyUVuRJzXXWDa8Gd12b
	 SpWhFowaxDFfGtAmIxPRWHxm30UnOfRwh1OmPoOZ4vSeZCjIX1KYVojsANOC4ENsV7
	 lGGGbj+gZOGwlRWJIZSZPXjl+bRjNFeNGEzF9SJCKmN3n6Xmnf37vuiXhLEB6la7GT
	 +HAswJ4PlCt9w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v13 1/2] regulator: dt-bindings: Document MediaTek
 MT6373 PMIC Regulators
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
In-Reply-To: <20261210101219.9931-2-angelogioacchino.delregno@collabora.com>
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-2-angelogioacchino.delregno@collabora.com>
Date: Thu, 10 Dec 2026 14:04:06 +0000
Message-Id: <179691144689.176092.3311439368049187803.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=358; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EPniUu81lkD6gwu8plTDLsmebSLeF4sxO5+W9TgrY3M=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlNoYr5TDVrOV8axv49Fnc2599sj5T5NtVb528Nt334
 52q5duNO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARxaeMDL0L8n+eP/P2yprq
 pqz2+zWP6rZv+Kggwd7jFe+1fPeS2zIMf6W7KpI6eJdkt+/QNtvmIbVsovJLLmbzucIOK58+PVf
 KxwQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add bindings for the regulators found in the MediaTek MT6363 PMIC,
> usually found in board designs using the MT6991 Dimensity 9400 and
> on MT8196 Kompanio SoC for Chromebooks, along with the MT6316 and
> MT6363 PMICs.

> +required:
> +  - compatible
> +  - reg

The driver says interrupts are mandatory.

-- 
Mark Brown <broonie@kernel.org>

