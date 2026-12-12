Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8243606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 12:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uWMttgap;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYguqjIA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FPQnMSIzzzsGGfyGPPeT9lXanhIVkcf5bomMiF9Vr7g=; b=uWMttgap3lfu4zyJwaTEslk2jJ
	JSPw5dLCNvgfCqNSA8xmer7LKKU+7VQ7psnVOtdqjDYCOpQUFMdWL9meHjEeCGRw92Xm4yN85jtci
	MerQ/jqISCRMhC5EXvJ4E56Zsru16POzP8pxyVeVP9L7hsAoX1Ed0EFvRHbX9cua7r7U/Vka3fvVM
	dmvKEbxbNMQMMCqAvz0GwcpP+SWregHJx6dUFSfvP7Bz2Se6ZwEfk/vXCJkH77PE7P4OVpeY0MuHJ
	UBSMq1pifh751yRj/7pJQhmyo1N4BwdIt3Rt1bQTDmyMMXyJ4TolsYDqEeIS0Jzxwm0IHMqxPxC/Y
	XeyGcqmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMQR-000000033p7-1fJT;
	Sat, 12 Dec 2026 12:42:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMQP-000000033oF-2mNh;
	Sat, 12 Dec 2026 12:42:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D8D0260D9A;
	Sat, 12 Dec 2026 12:42:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69501F01562;
	Sat, 12 Dec 2026 12:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797079324;
	bh=FPQnMSIzzzsGGfyGPPeT9lXanhIVkcf5bomMiF9Vr7g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iYguqjIABEaVua8j+YBUzhmMvWjc/bZjItQzHUZrfdFr63IfvauRttj64YSarzhDB
	 yMaaXAJ2lvcPjI80p4sLBc+BGeXyFDLXdjEjeIdPLKUi7avcCga0AG+/wSxPE9iOcM
	 gNwrebjZl28Qf4piKjxPWgy4bEyOwpTwKPerHDza0G1wf3Cmq/FxkgVrcASiTTUvXi
	 lYX2J0yMOLei9CKOj+oNNjklWW0xADzVvZtuVjBBkMOH+uN/htDAx7qmKU2nFlDswq
	 Tc/KnB/y0nUnGAzGZ1EXfiF55xGV2gCc7+vdxURDyE3/TDgq6/8rg/ojV2XMQtIBKH
	 zCEa70g+FJrXg==
Date: Sat, 12 Dec 2026 20:41:59 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>, devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] platform/chrome: of_hw_prober: Support trackpad
 probing on Tarkin
Message-ID: <ax1BF9-B6fAokrmX@tzungbi-laptop>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
 <20261211133756.18950-4-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211133756.18950-4-sinha.aryan03@gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 07:07:43PM +0530, Aryan Sinha wrote:
> Tarkin ships with either a Pixart or an Elan trackpad on the same bus.
> Both are always powered and expose no reset or enable line, so the dumb
> prober can pick whichever one answers, as it does on the Corsola boards.
> 
> [...]

Applied to

    https://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git for-next

[3/3] platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
      commit: f7f3a34dd8db7dbb19b2373f30a8704997a22a57

Thanks!

