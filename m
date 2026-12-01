Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF19F606A320
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 03:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XR/CxRG4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ep5szvug
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XlBLcFJeMb4R/b9DJSZTgjmp1IZkUU7O3v+tAZ8w8EI=; b=XR/CxRG4+UKE/ZieplxeB7r87K
	O4yiPMSZiVkgXyr25H38xSuCRpn24YS7/3Cft/mhGj2Wb2NHUrxC7F8+LTCSGBxYWcJGMRj8emzdR
	9FfhIxZSOGmNGRejjhgiGkaeAypRUoL8iaJxMruntvNA5j6UPtASeuMXpbQMLRU/oMSbhfwAfpZZo
	ZcdO3YoRMHvwCpZOAm/Wq5UBJ5maOppdkI+iijeFGO6ex57v2Ar8DcSxeJA47Bh04ZZdAO2TufLHh
	UO1OqY2DyJvdSZTgTzWSsxvP0HGZtrC9KV1qVQTaezbcWzu9ZOfsvEqULEaC16V/4dqPytV+h52Z1
	hiH68EXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE8m-00000006Oad-1O8w;
	Tue, 01 Dec 2026 03:02:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE8k-00000006OaP-1uf0;
	Tue, 01 Dec 2026 03:02:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CF9A6203D;
	Tue,  1 Dec 2026 03:02:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9E11F00893;
	Tue,  1 Dec 2026 03:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094165;
	bh=XlBLcFJeMb4R/b9DJSZTgjmp1IZkUU7O3v+tAZ8w8EI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ep5szvugRdLp/a+P778NH3iUzNDVpTHw/JWA3JCoU0oIAEyOC0rIZqknFRH98Mg2i
	 CxveKZPi4Q0cMnymhZKdlvSKKqlcxXnW9jnstEKZV9W8SOLrdxc6IXbHfky3uLaNfV
	 Qr8lKQALfLVaFpnd3PY+Etwhn6YjJUlnCy+ii0FKo4nxWE63RVO1+S6cBRARf42GiU
	 /jfEcjEDhyKoTF1K4TwrXTPnZ63b/KeyHge5ZGsxKbF3blm0nBeXZ8CUBcJhQ4lIiO
	 zkUiHm1fK9/al2jj1hZ0qyTbD+hLMRqYoI6ONelX8DFocxfRUwN+tMWdS7eQS6yWRg
	 9LOKzcG2nqzUw==
Date: Mon, 30 Nov 2026 21:02:42 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: =?utf-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>, devicetree@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-mediatek@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Jens Emil Schulz =?iso-8859-1?Q?=D8stergaard?= <jensemil.schulzostergaard@microchip.com>,
	linux-arm-kernel@lists.infradead.org,
	John Crispin <john@phrozen.org>, UNGLinuxDriver@microchip.com,
	Daniel Golle <daniel@makrotopia.org>, linux-kernel@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>,
	Marek Vasut <marex@denx.de>, Conor Dooley <conor+dt@kernel.org>,
	Landen Chao <Landen.Chao@mediatek.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Hauke Mehrtens <hauke@hauke-m.de>, DENG Qingfang <dqfext@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Woojung Huh <woojung.huh@microchip.com>
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: dsa: nxp,sja1105:
 Properly apply ports up to 11th port
Message-ID: <179609416219.4035596.12043024099927951818.robh@kernel.org>
References: <20261122160907.200727-3-krzysztof.kozlowski@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122160907.200727-3-krzysztof.kozlowski@oss.qualcomm.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 22 Nov 2026 17:09:08 +0100, Krzysztof Kozlowski wrote:
> nxp,sja1110 devices have up to 11 ports in DTS (highest port@a), so the
> pattern was missing applying schema to the last one.  Fix this by
> dropping the unit address from the pattern completely and adding proper
> constrain on the 'reg' property, so child nodes beyond port@a will be
> properly flagged as incorrect.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/net/dsa/nxp,sja1105.yaml | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


